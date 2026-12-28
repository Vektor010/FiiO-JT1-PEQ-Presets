$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing

$repoDir = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$measDir = Join-Path $repoDir "measurements"
$profDir = Join-Path $repoDir "presets"
$imgDir  = Join-Path $repoDir "images"
$eduDir  = Join-Path $imgDir "edu"
New-Item -ItemType Directory -Force -Path $imgDir, $eduDir | Out-Null

function Parse-FR($path) {
    $pts = New-Object System.Collections.Generic.List[object]
    foreach ($line in [System.IO.File]::ReadLines($path)) {
        if ($line -match '^\s*([0-9]+(?:\.[0-9]+)?)\s+([-+]?[0-9]+(?:\.[0-9]+)?)') {
            $pts.Add([PSCustomObject]@{ F = [double]$Matches[1]; dB = [double]$Matches[2] })
        }
    }
    return $pts
}

function Interp-FR($pts, [double]$freq) {
    if ($freq -le $pts[0].F) { return $pts[0].dB }
    if ($freq -ge $pts[$pts.Count - 1].F) { return $pts[$pts.Count - 1].dB }
    for ($i = 0; $i -lt $pts.Count - 1; $i++) {
        $f0 = $pts[$i].F; $d0 = $pts[$i].dB; $f1 = $pts[$i+1].F; $d1 = $pts[$i+1].dB
        if ($freq -ge $f0 -and $freq -le $f1) {
            return $d0 + (([Math]::Log10($freq) - [Math]::Log10($f0)) / ([Math]::Log10($f1) - [Math]::Log10($f0))) * ($d1 - $d0)
        }
    }
    return 0.0
}

function Parse-EQ($path) {
    $preamp = 0.0; $filters = New-Object System.Collections.Generic.List[object]
    foreach ($line in [System.IO.File]::ReadLines($path)) {
        if ($line -match '^\s*Preamp:\s*([-+]?[0-9]+(?:\.[0-9]+)?)\s*dB') { $preamp = [double]$Matches[1] }
        elseif ($line -match '^\s*Filter\s+\d+:\s+(ON|OFF)\s+(PK|LSC|HSC)\s+Fc\s+([0-9]+(?:\.[0-9]+)?)\s*Hz\s+Gain\s+([-+]?[0-9]+(?:\.[0-9]+)?)\s*dB\s+Q\s+([0-9]+(?:\.[0-9]+)?)') {
            if ($Matches[1].ToUpper() -eq "ON") {
                $filters.Add([PSCustomObject]@{ Type=$Matches[2].ToUpper(); Fc=[double]$Matches[3]; Gain=[double]$Matches[4]; Q=[double]$Matches[5] })
            }
        }
    }
    return [PSCustomObject]@{ Preamp=$preamp; Filters=$filters }
}

function Biquad-dB([string]$ftype, [double]$fc, [double]$gainDb, [double]$q, [double]$freq, [double]$fs = 48000.0) {
    if ([Math]::Abs($gainDb) -lt 1e-9) { return 0.0 }
    $A = [Math]::Pow(10.0, $gainDb / 40.0); $w0 = 2.0 * [Math]::PI * $fc / $fs
    $cosw0 = [Math]::Cos($w0); $sinw0 = [Math]::Sin($w0); $alpha = $sinw0 / (2.0 * $q)
    if ($ftype -eq "PK") {
        $b0 = 1.0 + $alpha * $A; $b1 = -2.0 * $cosw0; $b2 = 1.0 - $alpha * $A
        $a0 = 1.0 + $alpha / $A; $a1 = -2.0 * $cosw0; $a2 = 1.0 - $alpha / $A
    } elseif ($ftype -eq "LSC") {
        $sqA = [Math]::Sqrt($A)
        $b0 = $A * (($A + 1.0) - ($A - 1.0) * $cosw0 + 2.0 * $sqA * $alpha)
        $b1 = 2.0 * $A * (($A - 1.0) - ($A + 1.0) * $cosw0)
        $b2 = $A * (($A + 1.0) - ($A - 1.0) * $cosw0 - 2.0 * $sqA * $alpha)
        $a0 = ($A + 1.0) + ($A - 1.0) * $cosw0 + 2.0 * $sqA * $alpha
        $a1 = -2.0 * (($A - 1.0) + ($A + 1.0) * $cosw0)
        $a2 = ($A + 1.0) + ($A - 1.0) * $cosw0 - 2.0 * $sqA * $alpha
    } elseif ($ftype -eq "HSC") {
        $sqA = [Math]::Sqrt($A)
        $b0 = $A * (($A + 1.0) + ($A - 1.0) * $cosw0 + 2.0 * $sqA * $alpha)
        $b1 = -2.0 * $A * (($A - 1.0) + ($A + 1.0) * $cosw0)
        $b2 = $A * (($A + 1.0) + ($A - 1.0) * $cosw0 - 2.0 * $sqA * $alpha)
        $a0 = ($A + 1.0) - ($A - 1.0) * $cosw0 + 2.0 * $sqA * $alpha
        $a1 = 2.0 * (($A - 1.0) - ($A + 1.0) * $cosw0)
        $a2 = ($A + 1.0) - ($A - 1.0) * $cosw0 - 2.0 * $sqA * $alpha
    }
    $w = 2.0 * [Math]::PI * $freq / $fs
    $cw1 = [Math]::Cos(-$w); $sw1 = [Math]::Sin(-$w); $cw2 = [Math]::Cos(-2.0 * $w); $sw2 = [Math]::Sin(-2.0 * $w)
    $nr = $b0 + $b1 * $cw1 + $b2 * $cw2; $ni = $b1 * $sw1 + $b2 * $sw2
    $dr = $a0 + $a1 * $cw1 + $a2 * $cw2; $di = $a1 * $sw1 + $a2 * $sw2
    return 10.0 * [Math]::Log10(($nr * $nr + $ni * $ni) / ($dr * $dr + $di * $di))
}

$L = Parse-FR (Join-Path $measDir "FiiO_JT1_L.txt")
$R = Parse-FR (Join-Path $measDir "FiiO_JT1_R.txt")
$H = Parse-FR (Join-Path $measDir "Harman_2018_Target.txt")
$L500 = Interp-FR $L 500.0; $R500 = Interp-FR $R 500.0; $H500 = Interp-FR $H 500.0

function Get-StockAt([double]$f) {
    return (((Interp-FR $L $f) - $L500 + 60.0) + ((Interp-FR $R $f) - $R500 + 60.0)) / 2.0
}
function Get-HarmanAt([double]$f) {
    return (Interp-FR $H $f) - $H500 + 60.0
}
function Get-EqAt($eq, [double]$f) {
    $g = 0.0; foreach ($fl in $eq.Filters) { $g += Biquad-dB $fl.Type $fl.Fc $fl.Gain $fl.Q $f 48000.0 }
    return $g
}

$freqs = New-Object System.Collections.Generic.List[double]
$stockNorm = New-Object System.Collections.Generic.List[double]
$hNorm = New-Object System.Collections.Generic.List[double]
for ($i = 0; $i -le 600; $i++) {
    $f = 20.0 * [Math]::Pow(1000.0, $i / 600.0)
    $freqs.Add($f)
    $stockNorm.Add((Get-StockAt $f))
    $hNorm.Add((Get-HarmanAt $f))
}

# Shared color palette
$cBg      = [System.Drawing.Color]::FromArgb(18, 20, 26)
$cPlotBg  = [System.Drawing.Color]::FromArgb(24, 27, 35)
$cGrid    = [System.Drawing.Color]::FromArgb(46, 52, 66)
$cBorder  = [System.Drawing.Color]::FromArgb(75, 84, 105)
$cWhite   = [System.Drawing.Color]::FromArgb(240, 244, 250)
$cMuted   = [System.Drawing.Color]::FromArgb(160, 172, 195)
$cCyan    = [System.Drawing.Color]::FromArgb(0, 212, 255)
$cGreen   = [System.Drawing.Color]::FromArgb(145, 225, 135)
$cAmber   = [System.Drawing.Color]::FromArgb(255, 168, 38)
$cPurple  = [System.Drawing.Color]::FromArgb(168, 130, 255)
$cRed     = [System.Drawing.Color]::FromArgb(255, 92, 118)
$cStock   = [System.Drawing.Color]::FromArgb(125, 136, 158)

function New-Canvas([int]$W = 1440, [int]$H = 860, [double]$scale = 2.0) {
    $bmp = New-Object System.Drawing.Bitmap ([int]($W * $scale)), ([int]($H * $scale))
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    if ($scale -ne 1.0) { $g.ScaleTransform($scale, $scale) }
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAlias
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    $g.Clear($cBg)
    return @{ Bmp = $bmp; G = $g }
}

function Draw-FRGrid($g, [int]$padL, [int]$padT, [int]$plotW, [int]$plotH, [double]$minDb, [double]$maxDb, [int]$stepDb = 5, [bool]$drawBands = $true) {
    $g.FillRectangle((New-Object System.Drawing.SolidBrush $cPlotBg), $padL, $padT, $plotW, $plotH)
    $fx = { param([double]$f) $padL + ([Math]::Log10($f) - [Math]::Log10(20.0)) / ([Math]::Log10(20000.0) - [Math]::Log10(20.0)) * $plotW }
    $dy = { param([double]$d) $padT + ($maxDb - $d) / ($maxDb - $minDb) * $plotH }

    if ($drawBands) {
        $bands = @(
            @{ F0=20;    F1=60;    Name="Sub-bass";   Desc="Depth";     A=18; C=$cCyan },
            @{ F0=60;    F1=250;   Name="Bass";       Desc="Punch";     A=14; C=$cAmber },
            @{ F0=250;   F1=500;   Name="Lower Mids"; Desc="Body";      A=12; C=$cGreen },
            @{ F0=500;   F1=2000;  Name="Midrange";   Desc="Vocals";    A=10; C=$cWhite },
            @{ F0=2000;  F1=4000;  Name="Upper Mids"; Desc="Clarity";   A=14; C=$cCyan },
            @{ F0=4000;  F1=6000;  Name="Presence";   Desc="Detail";    A=14; C=$cPurple },
            @{ F0=6000;  F1=10000; Name="Treble";     Desc="Brightness";A=12; C=$cAmber },
            @{ F0=10000; F1=20000; Name="Air";        Desc="Space";     A=10; C=$cRed }
        )
        $bFont = New-Object System.Drawing.Font("Segoe UI Variable Text", 9.0, [System.Drawing.FontStyle]::Bold)
        $sFont = New-Object System.Drawing.Font("Segoe UI Variable Text", 8.0)
        $bPen  = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(40, 255, 255, 255)), 1
        $bPen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dot
        foreach ($b in $bands) {
            $x0 = [float](& $fx $b.F0); $x1 = [float](& $fx $b.F1)
            $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb($b.A, $b.C))), $x0, $padT, ($x1 - $x0), 38)
            $g.DrawLine($bPen, $x0, $padT, $x0, ($padT + $plotH))
            $cx = ($x0 + $x1) / 2.0
            $sf = New-Object System.Drawing.StringFormat; $sf.Alignment = [System.Drawing.StringAlignment]::Center
            $g.DrawString($b.Name, $bFont, (New-Object System.Drawing.SolidBrush $cWhite), $cx, ($padT + 4), $sf)
            $g.DrawString($b.Desc, $sFont, (New-Object System.Drawing.SolidBrush $cMuted), $cx, ($padT + 19), $sf)
        }
    }

    $gridPen = New-Object System.Drawing.Pen $cGrid, 1
    $axisBrush = New-Object System.Drawing.SolidBrush $cMuted
    $fontAxis = New-Object System.Drawing.Font("Segoe UI Variable Text", 9.5)
    for ($db = $minDb; $db -le $maxDb; $db += $stepDb) {
        $y = [float](& $dy $db)
        $g.DrawLine($gridPen, $padL, $y, ($padL + $plotW), $y)
        $g.DrawString("$db dB", $fontAxis, $axisBrush, 18, ($y - 8))
    }
    foreach ($f in @(20, 30, 50, 100, 200, 300, 500, 1000, 2000, 3000, 5000, 10000, 20000)) {
        $x = [float](& $fx $f)
        $g.DrawLine($gridPen, $x, $padT, $x, ($padT + $plotH))
        $lbl = if ($f -ge 1000) { "$([int]($f/1000))k" } else { "$f" }
        $g.DrawString($lbl, $fontAxis, $axisBrush, ($x - 12), ($padT + $plotH + 8))
    }
    $g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1.5), $padL, $padT, $plotW, $plotH)
}

function Draw-Series($g, $xVals, $yVals, $color, [float]$width, [bool]$dashed, [int]$padL, [int]$padT, [int]$plotW, [int]$plotH, [double]$minDb, [double]$maxDb, [bool]$glow = $false) {
    $pts = New-Object System.Drawing.PointF[] $xVals.Count
    for ($i = 0; $i -lt $xVals.Count; $i++) {
        $x = $padL + ([Math]::Log10($xVals[$i]) - [Math]::Log10(20.0)) / ([Math]::Log10(20000.0) - [Math]::Log10(20.0)) * $plotW
        $v = [Math]::Max($minDb, [Math]::Min($maxDb, $yVals[$i]))
        $y = $padT + ($maxDb - $v) / ($maxDb - $minDb) * $plotH
        $pts[$i] = New-Object System.Drawing.PointF ([float]$x), ([float]$y)
    }
    if ($glow) {
        $gPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(45, $color)), ($width + 6.0)
        $g.DrawLines($gPen, $pts)
    }
    $pen = New-Object System.Drawing.Pen $color, $width
    if ($dashed) { $pen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash }
    $g.DrawLines($pen, $pts)
}

function Draw-AutoDeltaArrow($g, [double]$freq, [double]$stockDb, [double]$postDb, [double]$harmanDb, [double]$boxFreq, [double]$boxDb, [string]$roleText, $color, [int]$padL, [int]$padT, [int]$plotW, [int]$plotH, [double]$minDb, [double]$maxDb) {
    $fx = { param([double]$f) $padL + ([Math]::Log10($f) - [Math]::Log10(20.0)) / ([Math]::Log10(20000.0) - [Math]::Log10(20.0)) * $plotW }
    $dy = { param([double]$d) $padT + ($maxDb - $d) / ($maxDb - $minDb) * $plotH }

    $x0 = [float](& $fx $freq)
    $yS = [float](& $dy $stockDb)
    $yP = [float](& $dy $postDb)
    $yH = [float](& $dy $harmanDb)

    # Vertical arrow from Stock to Post-EQ
    $arrowPen = New-Object System.Drawing.Pen $color, 2.4
    $arrowCap = New-Object System.Drawing.Drawing2D.AdjustableArrowCap 5, 6
    $arrowPen.CustomEndCap = $arrowCap
    $g.DrawLine($arrowPen, $x0, $yS, $x0, $yP)

    # Dots on Stock, Post-EQ and Harman
    $g.FillEllipse((New-Object System.Drawing.SolidBrush $cStock), ($x0 - 3.5), ($yS - 3.5), 7, 7)
    $g.FillEllipse((New-Object System.Drawing.SolidBrush $color), ($x0 - 4.5), ($yP - 4.5), 9, 9)
    $g.FillEllipse((New-Object System.Drawing.SolidBrush $cGreen), ($x0 - 3.5), ($yH - 3.5), 7, 7)

    # Callout box computed purely from array values
    $deltaEq = $postDb - $stockDb
    $deltaH  = $postDb - $harmanDb
    $signEq  = if ($deltaEq -ge 0) { "+" } else { "" }
    $signH   = if ($deltaH -ge 0) { "+" } else { "" }
    $titleLine = ("{0:F0} Hz (ΔEQ: {1}{2:F1} dB)" -f $freq, $signEq, $deltaEq)
    $valsLine  = ("Stock {0:F1} → EQ {1:F1} | Harman {2:F1} (Δ {3}{4:F1} dB)" -f $stockDb, $postDb, $harmanDb, $signH, $deltaH)
    $fullText  = "$titleLine`n$roleText`n$valsLine"

    $font = New-Object System.Drawing.Font("Segoe UI Variable Text", 10.5)
    $sz = $g.MeasureString($fullText, $font)
    $bw = $sz.Width + 22; $bh = $sz.Height + 14
    $bx = [float](& $fx $boxFreq) - ($bw / 2.0)
    $by = [float](& $dy $boxDb) - ($bh / 2.0)

    # Connector line from mid-arrow (or Post-EQ) to box edge
    $connPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(140, $color)), 1.2
    $connPen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash
    $g.DrawLine($connPen, $x0, $yP, ($bx + $bw / 2.0), ($by + $bh / 2.0))

    $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(232, 16, 18, 24))), $bx, $by, $bw, $bh)
    $g.DrawRectangle((New-Object System.Drawing.Pen $color, 1.4), $bx, $by, $bw, $bh)
    $g.DrawString($fullText, $font, (New-Object System.Drawing.SolidBrush $cWhite), ($bx + 11), ($by + 7))
}

function Draw-Callout($g, [double]$freq, [double]$db, [double]$txFreq, [double]$txDb, [string]$text, $color, [int]$padL, [int]$padT, [int]$plotW, [int]$plotH, [double]$minDb, [double]$maxDb) {
    $fx = { param([double]$f) $padL + ([Math]::Log10($f) - [Math]::Log10(20.0)) / ([Math]::Log10(20000.0) - [Math]::Log10(20.0)) * $plotW }
    $dy = { param([double]$d) $padT + ($maxDb - $d) / ($maxDb - $minDb) * $plotH }
    $x0 = [float](& $fx $freq); $y0 = [float](& $dy $db)
    $x1 = [float](& $fx $txFreq); $y1 = [float](& $dy $txDb)
    $pen = New-Object System.Drawing.Pen $color, 1.5
    $g.DrawLine($pen, $x0, $y0, $x1, $y1)
    $g.FillEllipse((New-Object System.Drawing.SolidBrush $color), ($x0 - 4), ($y0 - 4), 8, 8)
    $font = New-Object System.Drawing.Font("Segoe UI Variable Text", 9.5)
    $sz = $g.MeasureString($text, $font)
    $bw = $sz.Width + 18; $bh = $sz.Height + 12
    $bx = $x1 - ($bw / 2.0); $by = $y1 - ($bh / 2.0)
    $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(228, 16, 18, 24))), $bx, $by, $bw, $bh)
    $g.DrawRectangle($pen, $bx, $by, $bw, $bh)
    $g.DrawString($text, $font, (New-Object System.Drawing.SolidBrush $cWhite), ($bx + 9), ($by + 6))
}

# --- PART A: 3 Profile Charts (Tonal Balance ONLY, without Preamp shift) ---
$profiles = @(
    @{
        File="01_CS2_Competitive.txt"; Img="01_CS2_Competitive.png"
        Title="FiiO JT1 — 01 CS2 Competitive (сравнение с Harman 2018)"
        SubExtra="8 полос PEQ, Preamp: -7.5 dB | Цель: контроль баса взрывов и разборчивость середины"
        Summary="Вывод: ослаблен бас (90 Hz -4.5 dB, 110 Hz -4.2 dB), выровнены 215/340 Hz (+5.0/+2.4 dB) и 3.8/4.95 kHz (+4.8/+2.6 dB), сглажены 2.4/6.15 kHz (-1.8 dB).`nЦель — разборчивость без резкости выстрелов. Пространственное позиционирование зависит также от HRTF и игрового аудиомикса."
        Points=@(
            @{ F=110.0;  BF=62.0;   BD=73.8; Role="Мидбас: снижение избыточной массы и гулкости"; C=$cAmber },
            @{ F=215.0;  BF=370.0;  BD=44.5; Role="Верхний бас / нижняя середина: плотность и телесность"; C=$cCyan },
            @{ F=3800.0; BF=4400.0; BD=73.8; Role="Верхняя середина / присутствие: детали и разборчивость"; C=$cCyan }
        )
    },
    @{
        File="02_Daily_Twitch_YouTube.txt"; Img="02_Daily_Twitch_YouTube.png"
        Title="FiiO JT1 — 02 Daily / Twitch / YouTube (сравнение с Harman 2018)"
        SubExtra="7 полос PEQ, Preamp: -7.1 dB | Цель: чистые голоса, стримы и комфорт без усталости"
        Summary="Вывод: убран гул мидбаса (108 Hz -6.0 dB), выровнены 215/340 Hz (+5.5/+2.5 dB) и 3.8/4.95 kHz (+4.6/+2.4 dB), сглажены 2.4 и 6.15 kHz (-2.0 dB).`nСбалансировано для чистых голосов, стримов и видео при длительном прослушивании."
        Points=@(
            @{ F=108.0;  BF=62.0;   BD=73.8; Role="Мидбас: снижение избыточной массы и гулкости"; C=$cAmber },
            @{ F=215.0;  BF=370.0;  BD=44.5; Role="Верхний бас / нижняя середина: плотность и телесность"; C=$cCyan },
            @{ F=3800.0; BF=4400.0; BD=73.8; Role="Верхняя середина / присутствие: детали и разборчивость"; C=$cCyan }
        )
    },
    @{
        File="03_Music_Reference.txt"; Img="03_Music_Reference.png"
        Title="FiiO JT1 — 03 Music Reference (сравнение с Harman 2018)"
        SubExtra="8 полос PEQ, Preamp: -8.0 dB | Отклонение от Harman (RMSE): 1.91 → 1.62 dB"
        Summary="Вывод: собран суббас (40 Hz -1.2 dB), очищен мидбас (108 Hz -6.4 dB), выровнены 215/340 Hz (+6.0/+2.8 dB) и 3.8/4.95 kHz (+5.0/+3.2 dB), сглажен 6.15 kHz (-1.8 dB).`nОпора на Harman 2018 AE/OE (RMSE 1.619 dB) с контролем пика 2.4 kHz (-1.6 dB) и без коррекции выше 8 kHz."
        Points=@(
            @{ F=108.0;  BF=62.0;   BD=73.8; Role="Мидбас: снижение избыточной массы и гулкости"; C=$cAmber },
            @{ F=215.0;  BF=370.0;  BD=44.5; Role="Верхний бас / нижняя середина: плотность и телесность"; C=$cCyan },
            @{ F=3800.0; BF=4400.0; BD=73.8; Role="Верхняя середина / присутствие: детали и разборчивость"; C=$cCyan }
        )
    },
    @{
        File="04_Universal_NoDAC_LowGain.txt"; Img="04_Universal_NoDAC_LowGain.png"
        Title="FiiO JT1 — 04 Universal / No-DAC / Low Gain (24/7)"
        SubExtra="8 полос PEQ, Preamp: -4.5 dB | Громкий профиль без отдельного ЦАПа (встройка / Equalizer APO)"
        Summary="Вывод: глубокий бас (45 Hz +3.8 dB), вырезана «бочка» мидбаса (108 Hz -6.4 dB), выровнены 215/340 Hz (+3.8/+1.6 dB) и 3.8/4.95 kHz (+3.5/+2.0 dB), сглажен 6.15 kHz (-1.6 dB).`nНа +3.5 dB громче Music Reference — глубокий удар без гула 24/7 для ПК без отдельного усилителя (встройка, Equalizer APO, Low Gain)."
        Points=@(
            @{ F=40.0;   BF=37.0;   BD=55.5; Role="Суббас: глубокий плотный удар без гула"; C=$cCyan },
            @{ F=108.0;  BF=175.0;  BD=74.0; Role="Мидбас: убрана «бочка» для чистого вокала"; C=$cAmber },
            @{ F=215.0;  BF=370.0;  BD=44.5; Role="Верхний бас / нижняя середина: плотность и телесность"; C=$cCyan },
            @{ F=3800.0; BF=4400.0; BD=73.8; Role="Верхняя середина / присутствие: детали и разборчивость"; C=$cCyan }
        )
    }
)

$postCurves = @{}
foreach ($p in $profiles) {
    $eq = Parse-EQ (Join-Path $profDir $p.File)
    $post = New-Object System.Collections.Generic.List[double]
    for ($i = 0; $i -lt $freqs.Count; $i++) {
        $post.Add($stockNorm[$i] + (Get-EqAt $eq $freqs[$i]))
    }
    $postCurves[$p.File] = $post

    $cv = New-Canvas 1800 1200 1.0; $g = $cv.G
    $padL = 95; $padT = 115; $plotW = 1655; $plotH = 925
    Draw-FRGrid $g $padL $padT $plotW $plotH 35 80 5 $true
    Draw-Series $g $freqs $hNorm     $cGreen 2.6 $true  $padL $padT $plotW $plotH 35 80 $false
    Draw-Series $g $freqs $stockNorm $cStock 2.6 $false $padL $padT $plotW $plotH 35 80 $false
    Draw-Series $g $freqs $post      $cCyan  3.8 $false $padL $padT $plotW $plotH 35 80 $true

    foreach ($pt in $p.Points) {
        $sVal = Get-StockAt $pt.F
        $hVal = Get-HarmanAt $pt.F
        $pVal = $sVal + (Get-EqAt $eq $pt.F)
        Draw-AutoDeltaArrow $g $pt.F $sVal $pVal $hVal $pt.BF $pt.BD $pt.Role $pt.C $padL $padT $plotW $plotH 35 80
    }

    $sub = ("Сравнение с эталоном Harman 2018 AE/OE (60 dB @ 500 Hz) | {0}" -f $p.SubExtra)
    $g.DrawString($p.Title, (New-Object System.Drawing.Font("Segoe UI Variable Display", 20, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 20)
    $g.DrawString($sub, (New-Object System.Drawing.Font("Segoe UI Variable Text", 12)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 62)

    # Legend bottom-left
    $lx = $padL + 20; $ly = $padT + $plotH - 112
    $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(224, 16, 18, 24))), $lx, $ly, 390, 94)
    $g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $lx, $ly, 390, 94)
    $legItems = @(
        @{ L="Harman 2018 AE/OE Target (ориентир)"; C=$cGreen; D=$true },
        @{ L="Stock FiiO JT1 (KB006x Avg L+R)"; C=$cStock; D=$false },
        @{ L="With EQ (итоговая АЧХ пресета)"; C=$cCyan; D=$false }
    )
    for ($k = 0; $k -lt 3; $k++) {
        $pen = New-Object System.Drawing.Pen $legItems[$k].C, 3.5
        if ($legItems[$k].D) { $pen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash }
        $cy = $ly + 19 + ($k * 28)
        $g.DrawLine($pen, ($lx + 14), $cy, ($lx + 48), $cy)
        $g.DrawString($legItems[$k].L, (New-Object System.Drawing.Font("Segoe UI Variable Text", 10.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($lx + 58), ($cy - 9))
    }

    $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 1094, $plotW, 78)
    $g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 1094, $plotW, 78)
    $g.DrawString($p.Summary, (New-Object System.Drawing.Font("Segoe UI Variable Text", 11.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 18), 1106)

    $cv.Bmp.Save((Join-Path $imgDir $p.Img), [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose(); $cv.Bmp.Dispose()
    Write-Host "Saved $($p.Img)"
}

# --- PART B: 04_Profiles_Comparison.png ---
$cv = New-Canvas 1800 1200 1.0; $g = $cv.G
$padL = 95; $padT = 115; $plotW = 1655; $plotH = 925
Draw-FRGrid $g $padL $padT $plotW $plotH 35 78 5 $true
Draw-Series $g $freqs $hNorm $cGreen 2.4 $true $padL $padT $plotW $plotH 35 78 $false
Draw-Series $g $freqs $stockNorm $cStock 2.2 $false $padL $padT $plotW $plotH 35 78 $false
Draw-Series $g $freqs $postCurves["01_CS2_Competitive.txt"] $cAmber 3.0 $false $padL $padT $plotW $plotH 35 78 $false
Draw-Series $g $freqs $postCurves["02_Daily_Twitch_YouTube.txt"] $cPurple 3.0 $false $padL $padT $plotW $plotH 35 78 $false
Draw-Series $g $freqs $postCurves["04_Universal_NoDAC_LowGain.txt"] $cRed 3.0 $false $padL $padT $plotW $plotH 35 78 $false
Draw-Series $g $freqs $postCurves["03_Music_Reference.txt"] $cCyan 3.4 $false $padL $padT $plotW $plotH 35 78 $true

$g.DrawString("Сравнение четырёх пресетов FiiO JT1 с эталоном Harman 2018", (New-Object System.Drawing.Font("Segoe UI Variable Display", 20, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 20)
$g.DrawString("Нормализовано 60.0 dB @ 500 Hz (замер GadgetryTech KB006x) | Каждый пресет решает свою задачу", (New-Object System.Drawing.Font("Segoe UI Variable Text", 12)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 62)

$lx = $padL + 20; $ly = $padT + $plotH - 195
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(224, 16, 18, 24))), $lx, $ly, 495, 175)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $lx, $ly, 495, 175)
$compLeg = @(
    @{ L="Harman 2018 AE/OE Target"; C=$cGreen; D=$true },
    @{ L="Stock FiiO JT1 (до PEQ)"; C=$cStock; D=$false },
    @{ L="01 CS2 Competitive (Preamp -7.5 dB, 8 полос)"; C=$cAmber; D=$false },
    @{ L="02 Daily / Twitch / YT (Preamp -7.1 dB, 7 полос)"; C=$cPurple; D=$false },
    @{ L="03 Music Reference (Preamp -8.0 dB, 8 полос)"; C=$cCyan; D=$false },
    @{ L="04 Universal / No-DAC / Low Gain (Preamp -4.5 dB, 8 полос)"; C=$cRed; D=$false }
)
for ($k = 0; $k -lt 6; $k++) {
    $pen = New-Object System.Drawing.Pen $compLeg[$k].C, 3.5
    if ($compLeg[$k].D) { $pen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash }
    $cy = $ly + 20 + ($k * 27)
    $g.DrawLine($pen, ($lx + 14), $cy, ($lx + 48), $cy)
    $g.DrawString($compLeg[$k].L, (New-Object System.Drawing.Font("Segoe UI Variable Text", 10.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($lx + 58), ($cy - 9))
}
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 1094, $plotW, 78)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 1094, $plotW, 78)
$g.DrawString("Выбор: шутеры (CS2) -> 01 | стримы и голос -> 02 | музыка (с ЦАПом) -> 03 | громкий 24/7 без ЦАПа -> 04.", (New-Object System.Drawing.Font("Segoe UI Variable Text", 11.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 18), 1120)
$cv.Bmp.Save((Join-Path $imgDir "04_Profiles_Comparison.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()
Write-Host "Saved 04_Profiles_Comparison.png"

# --- PART C: Educational Diagrams (images/edu/) ---

# EDU 1: How to Read FR & 8 Frequency Bands
$cv = New-Canvas 1440 860; $g = $cv.G
$padL = 80; $padT = 90; $plotW = 1320; $plotH = 540
Draw-FRGrid $g $padL $padT $plotW $plotH 35 79 5 $true
Draw-Series $g $freqs $hNorm $cGreen 2.5 $true $padL $padT $plotW $plotH 35 79 $false
Draw-Series $g $freqs $stockNorm $cAmber 3.0 $false $padL $padT $plotW $plotH 35 79 $false
$s110 = Get-StockAt 110.0; $s220 = Get-StockAt 220.0
Draw-Callout $g 500 60 360 66 "Ось X: Частота (Hz)`nСлева бас, справа высокие" $cWhite $padL $padT $plotW $plotH 35 79
Draw-Callout $g 110 $s110 85 72.5 ("Выше целевой линии ({0:F1} dB):`nизбыточная энергия участка" -f $s110) $cAmber $padL $padT $plotW $plotH 35 79
Draw-Callout $g 220 $s220 260 42.5 ("Ниже целевой линии ({0:F1} dB):`nнедостаток энергии участка" -f $s220) $cCyan $padL $padT $plotW $plotH 35 79
$g.DrawString("Урок 1: Как читать график АЧХ и частотные диапазоны", (New-Object System.Drawing.Font("Segoe UI Variable Display", 17, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 16)
$g.DrawString("График показывает относительный баланс частот (dB от 20 Hz до 20 kHz), а не реальный SPL в ушах", (New-Object System.Drawing.Font("Segoe UI Variable Text", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)

$bandCards = @(
    @{ T="Sub-bass (20-60 Hz)"; D="Глубина и низкочастотный фундамент" },
    @{ T="Bass (60-250 Hz)"; D="Удар, масса и плотность" },
    @{ T="Lower Mids (250-500 Hz)"; D="Телесность и нижняя середина" },
    @{ T="Midrange (500-2000 Hz)"; D="Основной диапазон голосов и инструментов" },
    @{ T="Upper Mids (2-4 kHz)"; D="Разборчивость и присутствие" },
    @{ T="Presence (4-6 kHz)"; D="Атака, детали и локализация звуков" },
    @{ T="Treble (6-10 kHz)"; D="Яркость, тарелки и сибилянты" },
    @{ T="Air (10-20 kHz)"; D="Ощущение пространства и верха" }
)
for ($i = 0; $i -lt 8; $i++) {
    $col = $i % 4; $row = [int][Math]::Floor($i / 4)
    $bx = $padL + ($col * 334); $by = 668 + ($row * 74)
    $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $bx, $by, 322, 64)
    $g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $bx, $by, 322, 64)
    $g.DrawString($bandCards[$i].T, (New-Object System.Drawing.Font("Segoe UI Variable Text", 10.0, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cCyan), ($bx + 10), ($by + 8))
    $g.DrawString($bandCards[$i].D, (New-Object System.Drawing.Font("Segoe UI Variable Text", 9.0)), (New-Object System.Drawing.SolidBrush $cWhite), ($bx + 10), ($by + 30))
}
$g.DrawString("Важно: границы диапазонов условные, а влияние частоты зависит от соседних участков, конкретных наушников и записи.", (New-Object System.Drawing.Font("Segoe UI Variable Text", 9.5, [System.Drawing.FontStyle]::Italic)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 822)
$cv.Bmp.Save((Join-Path $eduDir "01_How_To_Read_FR_and_Bands.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()

# EDU 2: Frequency, Gain, Q Factor (Real RBJ Biquad curves)
$cv = New-Canvas 1440 820; $g = $cv.G
$padL = 80; $padT = 90; $plotW = 1320; $plotH = 580
Draw-FRGrid $g $padL $padT $plotW $plotH -10 10 2 $false
$qWide = New-Object System.Collections.Generic.List[double]
$qMid  = New-Object System.Collections.Generic.List[double]
$qNarr = New-Object System.Collections.Generic.List[double]
$cutC  = New-Object System.Collections.Generic.List[double]
foreach ($f in $freqs) {
    $qWide.Add((Biquad-dB "PK" 1000 6.0 0.7 $f))
    $qMid.Add((Biquad-dB "PK" 1000 6.0 2.0 $f))
    $qNarr.Add((Biquad-dB "PK" 1000 6.0 6.0 $f))
    $cutC.Add((Biquad-dB "PK" 220 -6.0 1.4 $f))
}
Draw-Series $g $freqs $qWide $cCyan  3.0 $false $padL $padT $plotW $plotH -10 10 $false
Draw-Series $g $freqs $qMid  $cGreen 3.0 $false $padL $padT $plotW $plotH -10 10 $false
Draw-Series $g $freqs $qNarr $cAmber 3.0 $false $padL $padT $plotW $plotH -10 10 $false
Draw-Series $g $freqs $cutC  $cRed   3.0 $false $padL $padT $plotW $plotH -10 10 $false
Draw-Callout $g 1000 6.0 1000 8.6 "Frequency = 1000 Hz (центр)`nGain = +6.0 dB (высота)" $cWhite $padL $padT $plotW $plotH -10 10
Draw-Callout $g 500 (Biquad-dB "PK" 1000 6.0 0.7 500) 340 5.5 "Q = 0.7 (широкий купол)`nЗахватывает много частот" $cCyan $padL $padT $plotW $plotH -10 10
Draw-Callout $g 1080 (Biquad-dB "PK" 1000 6.0 6.0 1080) 3500 5.6 "Q = 6.0 (узкая игла)`nТочечный пик, риск при промахе" $cAmber $padL $padT $plotW $plotH -10 10
Draw-Callout $g 220 -6.0 220 -8.5 "Отрицательный Gain (-6.0 dB)`nОслабляет избыточную энергию" $cRed $padL $padT $plotW $plotH -10 10
$g.DrawString("Урок 2: Что такое Frequency, Gain и Q Factor (кривые RBJ Biquad)", (New-Object System.Drawing.Font("Segoe UI Variable Display", 17, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 16)
$g.DrawString("Три главных параметра каждого фильтра параметрического эквалайзера (PEQ)", (New-Object System.Drawing.Font("Segoe UI Variable Text", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 715, $plotW, 80)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 715, $plotW, 80)
$g.DrawString("• Frequency (Hz) — центр действия фильтра (например, 108 Hz = мидбас).`n• Gain (dB) — величина подъёма (+) или ослабления (-).`n• Q Factor — ширина полосы (Q 0.7-1.8 = плавно, Q > 4 = очень узко).", (New-Object System.Drawing.Font("Segoe UI Variable Text", 10)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 14), 723)
$cv.Bmp.Save((Join-Path $eduDir "02_PEQ_Parameters_Freq_Gain_Q.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()

# EDU 3: Filter Types PK, LSC, HSC
$cv = New-Canvas 1440 820; $g = $cv.G
$padL = 80; $padT = 90; $plotW = 1320; $plotH = 580
Draw-FRGrid $g $padL $padT $plotW $plotH -10 10 2 $false
$pkList = New-Object System.Collections.Generic.List[double]
$lscList = New-Object System.Collections.Generic.List[double]
$hscList = New-Object System.Collections.Generic.List[double]
foreach ($f in $freqs) {
    $lscList.Add((Biquad-dB "LSC" 95 -4.5 0.71 $f))
    $pkList.Add((Biquad-dB "PK" 1000 5.0 1.6 $f))
    $hscList.Add((Biquad-dB "HSC" 6000 4.0 0.71 $f))
}
Draw-Series $g $freqs $lscList $cAmber 3.2 $false $padL $padT $plotW $plotH -10 10 $false
Draw-Series $g $freqs $pkList  $cCyan  3.2 $false $padL $padT $plotW $plotH -10 10 $false
Draw-Series $g $freqs $hscList $cGreen 3.2 $false $padL $padT $plotW $plotH -10 10 $false
Draw-Callout $g 35 (Biquad-dB "LSC" 95 -4.5 0.71 35) 55 -7.5 "Low Shelf (LSC 95 Hz -4.5 dB)`nОпускает весь низ ниже порога" $cAmber $padL $padT $plotW $plotH -10 10
Draw-Callout $g 1000 5.0 1000 7.8 "Peak (PK 1000 Hz +5.0 dB)`nМеняет выбранный участок" $cCyan $padL $padT $plotW $plotH -10 10
Draw-Callout $g 12000 (Biquad-dB "HSC" 6000 4.0 0.71 12000) 9000 7.2 "High Shelf (HSC 6000 Hz +4.0 dB)`nПоднимает весь верх выше порога" $cGreen $padL $padT $plotW $plotH -10 10
$g.DrawString("Урок 3: Типы фильтров — Peak (PK), Low Shelf (LSC) и High Shelf (HSC)", (New-Object System.Drawing.Font("Segoe UI Variable Display", 17, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 16)
$g.DrawString("Почему в PEQ используют разные формы фильтров вместо одинаковых полос", (New-Object System.Drawing.Font("Segoe UI Variable Text", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 715, $plotW, 80)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 715, $plotW, 80)
$g.DrawString("• Peak (PK) — локальная коррекция (горб 108/110 Hz, провалы 215/340 Hz и 3.8/4.95 kHz).`n• Low Shelf (LSC) — плавная 'полка' для всего низа (в CS2 LSC 90 Hz -4.5 dB ослабляет гул взрывов).`n• High Shelf (HSC) — 'полка' для высоких частот (в профилях JT1 не применяется, т.к. >8 kHz не корректируются).", (New-Object System.Drawing.Font("Segoe UI Variable Text", 10)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 14), 723)
$cv.Bmp.Save((Join-Path $eduDir "03_Filter_Types_PK_LSC_HSC.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()

# EDU 4: Separate Preamp & Clipping Graph (Chart 04)
$cv = New-Canvas 1440 860; $g = $cv.G
$padL = 80; $padT = 90; $plotW = 1320; $plotH = 605
Draw-FRGrid $g $padL $padT $plotW $plotH -10 8 2 $false
$eqMusic = Parse-EQ (Join-Path $profDir "03_Music_Reference.txt")
$tfRaw = New-Object System.Collections.Generic.List[double]
$tfOld = New-Object System.Collections.Generic.List[double]
$tfNew = New-Object System.Collections.Generic.List[double]
$zeroLine = New-Object System.Collections.Generic.List[double]
$maxBoost = -999.0; $maxF = 0.0
foreach ($f in $freqs) {
    $sum = Get-EqAt $eqMusic $f
    if ($sum -gt $maxBoost) { $maxBoost = $sum; $maxF = $f }
    $tfRaw.Add($sum)
    $tfOld.Add($sum - 6.5)
    $tfNew.Add($sum + $eqMusic.Preamp)
    $zeroLine.Add(0.0)
}
$yZero = $padT + (8.0 - 0.0) / 18.0 * $plotH
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(35, 255, 70, 90))), $padL, $padT, $plotW, ($yZero - $padT))
Draw-Series $g $freqs $zeroLine $cRed   2.0 $true  $padL $padT $plotW $plotH -10 8 $false
Draw-Series $g $freqs $tfRaw    $cRed   2.8 $false $padL $padT $plotW $plotH -10 8 $false
Draw-Series $g $freqs $tfOld    $cAmber 2.5 $true  $padL $padT $plotW $plotH -10 8 $false
Draw-Series $g $freqs $tfNew    $cCyan  3.2 $false $padL $padT $plotW $plotH -10 8 $true

$valAtPeakRaw = Get-EqAt $eqMusic 3950.0
$valAtPeakOld = $valAtPeakRaw - 6.5
$valAtPeakNew = $valAtPeakRaw + $eqMusic.Preamp
Draw-Callout $g 3950.0 $valAtPeakRaw 1650 6.2 ("Без Preamp: {0:+0.00} dB выше 0 dBFS!`nЦифровой клиппинг и искажения" -f $valAtPeakRaw) $cRed $padL $padT $plotW $plotH -10 8
Draw-Callout $g 3950.0 $valAtPeakOld 6500 1.4 ("Preamp -6.5 dB (недостаточно)`nЗапас только {0:+0.00} dB" -f (-$valAtPeakOld)) $cAmber $padL $padT $plotW $plotH -10 8
Draw-Callout $g 3950.0 $valAtPeakNew 6500 -3.6 ("Preamp {0:F1} dB (утверждённый)`nЗапас {1:+0.00} dB (@ 48 kHz)" -f $eqMusic.Preamp, (-$valAtPeakNew)) $cCyan $padL $padT $plotW $plotH -10 8

$g.DrawString("График 04: Влияние Preamp, цифровой уровень и расчётный запас (на примере Music Reference)", (New-Object System.Drawing.Font("Segoe UI Variable Display", 17, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 16)
$g.DrawString("Preamp сдвигает всю кривую равномерно по вертикали, НЕ меняя тональный баланс | Запас 2.0 dB — внутренняя методология проекта", (New-Object System.Drawing.Font("Segoe UI Variable Text", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 736, $plotW, 100)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 736, $plotW, 100)
$g.DrawString("1. Preamp не исправляет тональный баланс: все три кривые имеют одинаковую форму и отличаются только вертикальным сдвигом.`n2. Для 03_Music_Reference макс. подъём = +5.91 dB @ 192 kHz (+5.85 dB @ 48 kHz), поэтому по формуле -MaxBoost - 2.0 dB Preamp = -8.0 dB (запас >= +2.09 dB).`n3. Итоговые значения: CS2 = -7.5 dB (запас >= +2.09 dB), Daily = -7.1 dB (запас >= +2.03 dB), Music = -8.0 dB (запас >= +2.09 dB).`n4. dB на этих графиках — это цифровой уровень/баланс, а не реальный SPL на ушах (реальную громкость задаёт усилитель Topping DX1 II).", (New-Object System.Drawing.Font("Segoe UI Variable Text", 10)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 14), 746)
$cv.Bmp.Save((Join-Path $eduDir "04_Preamp_and_Clipping_Audit.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()

# EDU 5: Raw -> Filters -> Corrected Pipeline
$cv = New-Canvas 1440 820; $g = $cv.G
$padL = 80; $padT = 90; $plotW = 1320; $plotH = 585
Draw-FRGrid $g $padL $padT $plotW $plotH 35 78 5 $false
$eqCurve60 = New-Object System.Collections.Generic.List[double]
foreach ($v in $tfRaw) { $eqCurve60.Add(60.0 + $v) }
Draw-Series $g $freqs $hNorm     $cGreen 2.0 $true  $padL $padT $plotW $plotH 35 78 $false
Draw-Series $g $freqs $stockNorm $cStock 2.2 $false $padL $padT $plotW $plotH 35 78 $false
Draw-Series $g $freqs $eqCurve60 $cAmber 2.4 $true  $padL $padT $plotW $plotH 35 78 $false
Draw-Series $g $freqs $postCurves["03_Music_Reference.txt"] $cCyan 3.2 $false $padL $padT $plotW $plotH 35 78 $true

$s108 = Get-StockAt 108.0; $e215 = 60.0 + (Get-EqAt $eqMusic 215.0); $p38 = (Get-StockAt 3800.0) + (Get-EqAt $eqMusic 3800.0)
Draw-Callout $g 108.0 $s108 75.0 73.5 ("Шаг 1: Сток JT1 ({0:F1} dB @ 108 Hz)`nИсходная АЧХ до коррекции" -f $s108) $cStock $padL $padT $plotW $plotH 35 78
Draw-Callout $g 215.0 $e215 320.0 70.5 ("Шаг 2: Кривая PEQ ({0:+0.0} dB @ 215 Hz)`nОслабляет горбы и поднимает провалы" -f (Get-EqAt $eqMusic 215.0)) $cAmber $padL $padT $plotW $plotH 35 78
Draw-Callout $g 3800.0 $p38 4600.0 73.5 ("Шаг 3: Сток + PEQ = {0:F1} dB @ 3.8 kHz`nПриближение к Harman 2018" -f $p38) $cCyan $padL $padT $plotW $plotH 35 78
$g.DrawString("Урок 5: Как исходная АЧХ превращается в скорректированную", (New-Object System.Drawing.Font("Segoe UI Variable Display", 17, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 16)
$g.DrawString("Сложение: Исходная АЧХ наушников (серая) + Кривая PEQ (оранжевая) = Тональный баланс With EQ (голубая)", (New-Object System.Drawing.Font("Segoe UI Variable Text", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 715, $plotW, 80)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 715, $plotW, 80)
$g.DrawString("• Почему не копируем Harman на 100%? Узкий провал 680 Hz (0.31 oct) и провал 9.3 kHz (0.20 oct) — это резонансы корпуса и пинны стенда.`n  Их нельзя компенсировать узким положительным Gain: это создаст искажения и окрас на реальной голове.`n• Поэтому корректируются только широкие подтверждённые отклонения (108 Hz, 215/340 Hz, 3.8/4.95 kHz) при сохранении естественных тембров.", (New-Object System.Drawing.Font("Segoe UI Variable Text", 10)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 14), 723)
$cv.Bmp.Save((Join-Path $eduDir "05_Raw_to_Corrected_Pipeline.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()

# EDU 0: How to Read Preset Charts (Cheat Sheet on real Music Reference data)
$cv = New-Canvas 1800 1260 1.0; $g = $cv.G
$padL = 95; $padT = 115; $plotW = 1655; $plotH = 825
Draw-FRGrid $g $padL $padT $plotW $plotH 35 80 5 $true
Draw-Series $g $freqs $hNorm $cGreen 2.6 $true $padL $padT $plotW $plotH 35 80 $false
Draw-Series $g $freqs $stockNorm $cStock 2.6 $false $padL $padT $plotW $plotH 35 80 $false
Draw-Series $g $freqs $postCurves["03_Music_Reference.txt"] $cCyan 3.8 $false $padL $padT $plotW $plotH 35 80 $true

# Real delta arrow at 108 Hz (cut) and real callout box at 215 Hz (boost)
$s108m = Get-StockAt 108.0; $p108m = $s108m + (Get-EqAt $eqMusic 108.0)
$fx0 = { param([double]$f) $padL + ([Math]::Log10($f) - [Math]::Log10(20.0)) / ([Math]::Log10(20000.0) - [Math]::Log10(20.0)) * $plotW }
$dy0 = { param([double]$d) $padT + (80.0 - $d) / (80.0 - 35.0) * $plotH }
$arrow108 = New-Object System.Drawing.Pen $cRed, 2.6
$arrow108.CustomEndCap = New-Object System.Drawing.Drawing2D.AdjustableArrowCap 5, 6
$g.DrawLine($arrow108, [float](& $fx0 108.0), [float](& $dy0 $s108m), [float](& $fx0 108.0), [float](& $dy0 $p108m))

$s215m = Get-StockAt 215.0; $h215m = Get-HarmanAt 215.0; $p215m = $s215m + (Get-EqAt $eqMusic 215.0)
Draw-AutoDeltaArrow $g 215.0 $s215m $p215m $h215m 365.0 43.0 "Верхний бас / нижняя середина: плотность и телесность" $cCyan $padL $padT $plotW $plotH 35 80

# 6 numbered callouts pointing to real chart elements
Draw-Callout $g 55.0 (Get-StockAt 55.0) 31.0 72.5 "[1] Три линии`nСерая = до EQ, Пунктир = цель, Голубая = после EQ" $cWhite $padL $padT $plotW $plotH 35 80
Draw-Callout $g 500.0 60.0 520.0 72.5 "[2] Ось Y (dB) — баланс`nВсе линии выровнены к 60 dB @ 500 Hz" $cGreen $padL $padT $plotW $plotH 35 80
Draw-Callout $g 1700.0 35.3 1950.0 41.0 "[3] Ось X (Hz) — спектр`nСлева бас -> Центр голоса -> Справа детали" $cAmber $padL $padT $plotW $plotH 35 80
Draw-Callout $g 108.0 $p108m 140.0 74.0 "[4] Стрелка ΔEQ`nВниз = убрали лишнее, Вверх = добавили" $cRed $padL $padT $plotW $plotH 35 80
Draw-Callout $g 500.0 44.5 760.0 51.0 "[5] Карточка с цифрами`nΔEQ = сдвиг фильтра | Δ = остаток до цели" $cCyan $padL $padT $plotW $plotH 35 80
Draw-Callout $g 9300.0 (Get-StockAt 9300.0) 11500.0 72.5 "[6] Зона > 8 kHz`nАртефакты стенда и уха — туда EQ не лезет" $cMuted $padL $padT $plotW $plotH 35 80

# Legend bottom-left
$lx = $padL + 20; $ly = $padT + $plotH - 110
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(228, 16, 18, 24))), $lx, $ly, 390, 94)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $lx, $ly, 390, 94)
$leg0 = @(
    @{ L="Harman 2018 AE/OE Target (ориентир)"; C=$cGreen; D=$true },
    @{ L="Stock FiiO JT1 (KB006x Avg L+R)"; C=$cStock; D=$false },
    @{ L="With EQ (03_Music_Reference)"; C=$cCyan; D=$false }
)
for ($k = 0; $k -lt 3; $k++) {
    $pen = New-Object System.Drawing.Pen $leg0[$k].C, 3.5
    if ($leg0[$k].D) { $pen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash }
    $cy = $ly + 19 + ($k * 28)
    $g.DrawLine($pen, ($lx + 14), $cy, ($lx + 48), $cy)
    $g.DrawString($leg0[$k].L, (New-Object System.Drawing.Font("Segoe UI Variable Text", 10.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($lx + 58), ($cy - 9))
}

$g.DrawString("Шпаргалка новичка: как читать графики пресетов (на примере 03_Music_Reference)", (New-Object System.Drawing.Font("Segoe UI Variable Display", 20, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 20)
$g.DrawString("Реальный график пресета: все цифры рассчитаны из измерений GadgetryTech (KB006x) и RBJ Biquad", (New-Object System.Drawing.Font("Segoe UI Variable Text", 12)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 62)

$cheatCards = @(
    @{ T="[1] Три линии на графике"; C=$cWhite; D="Серая — звук JT1 из коробки (Stock).`nЗелёный пунктир — ориентир Harman 2018.`nГолубая — итоговый звук после включения пресета." },
    @{ T="[2] Ось Y (dB) — баланс, не громкость"; C=$cGreen; D="Кривые сведены к 60 dB @ 500 Hz. Если линия выше —`nэтих частот больше нормы, если ниже — их не хватает.`nОбщую громкость задаёт ваш ЦАП/усилитель." },
    @{ T="[3] Ось X (Hz) — от баса к высоким"; C=$cAmber; D="Слева (20–250 Hz): глубина и удар баса.`nЦентр (250–2000 Hz): голоса и основные инструменты.`nСправа (2–20 kHz): чёткость, детали, тарелки и воздух." },
    @{ T="[4] Стрелки ΔEQ — работа фильтров"; C=$cRed; D="Стрелка вниз (108 Hz): убрали лишний гул или резкость.`nСтрелка вверх (215 Hz): подняли провал на середине.`nКоррекции широкие и плавные, без узких игл." },
    @{ T="[5] Расшифровка карточки с цифрами"; C=$cCyan; D="ΔEQ — сколько добавил или убрал фильтр.`nStock → EQ — уровень до и после включения пресета.`nHarman (Δ) — значение ориентира и остаток до него." },
    @{ T="[6] Почему зону > 8 kHz не трогают"; C=$cMuted; D="Резкие зубцы справа — это резонансы стенда и формы уха.`nНа реальной голове они сдвигаются по частоте,`nпоэтому выравнивать их эквалайзером вредно." }
)
for ($i = 0; $i -lt 6; $i++) {
    $col = $i % 3; $row = [int][Math]::Floor($i / 3)
    $bx = $padL + ($col * 557); $by = 995 + ($row * 124)
    $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(24, 28, 38))), $bx, $by, 540, 112)
    $g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $bx, $by, 540, 112)
    $g.DrawString($cheatCards[$i].T, (New-Object System.Drawing.Font("Segoe UI Variable Text", 11.5, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cheatCards[$i].C), ($bx + 14), ($by + 10))
    $g.DrawString($cheatCards[$i].D, (New-Object System.Drawing.Font("Segoe UI Variable Text", 10.0)), (New-Object System.Drawing.SolidBrush $cWhite), ($bx + 14), ($by + 36))
}
$cv.Bmp.Save((Join-Path $eduDir "00_How_To_Read_Preset_Chart.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()
Write-Host "Saved 00_How_To_Read_Preset_Chart.png"

# --- PART D: Bonus FiiO FT1 Music Reference Chart (1800x1200) ---
$ft1LData = Parse-FR (Join-Path $measDir "FiiO_FT1_L.txt")
$ft1RData = Parse-FR (Join-Path $measDir "FiiO_FT1_R.txt")
$ft1Pts = New-Object System.Collections.Generic.List[object]
for ($i = 0; $i -lt $freqs.Count; $i++) {
    $f = $freqs[$i]
    $avg = ((Interp-FR $ft1LData $f) + (Interp-FR $ft1RData $f)) / 2.0
    $ft1Pts.Add([PSCustomObject]@{ F = $f; dB = $avg })
}
$ft1At500 = Interp-FR $ft1Pts 500.0
$ft1Norm = New-Object System.Collections.Generic.List[double]
$ft1NormPts = New-Object System.Collections.Generic.List[object]
foreach ($pt in $ft1Pts) {
    $v = $pt.dB - $ft1At500 + 60.0
    $ft1Norm.Add($v)
    $ft1NormPts.Add([PSCustomObject]@{ F = $pt.F; dB = $v })
}
$eqFT1 = Parse-EQ (Join-Path $profDir "ft1\FiiO_FT1_Music_Reference.txt")
$ft1Post = New-Object System.Collections.Generic.List[double]
for ($i = 0; $i -lt $freqs.Count; $i++) { $ft1Post.Add($ft1Norm[$i] + (Get-EqAt $eqFT1 $freqs[$i])) }
function Get-FT1At([double]$f) { Interp-FR $ft1NormPts $f }

$cv = New-Canvas 1800 1200 1.0; $g = $cv.G
$padL = 95; $padT = 115; $plotW = 1655; $plotH = 925
Draw-FRGrid $g $padL $padT $plotW $plotH 35 80 5 $true
Draw-Series $g $freqs $hNorm   $cGreen 2.6 $true  $padL $padT $plotW $plotH 35 80 $false
Draw-Series $g $freqs $ft1Norm $cStock 2.6 $false $padL $padT $plotW $plotH 35 80 $false
Draw-Series $g $freqs $ft1Post $cCyan  3.8 $false $padL $padT $plotW $plotH 35 80 $true

$ftPts = @(
    @{ F=108.0;  BF=105.0;  BD=73.5; C=$cAmber; Role="Ударный бас: убран избыток, без гула и маскировки" },
    @{ F=1850.0; BF=1450.0; BD=74.0; C=$cAmber; Role="Середина / вокал: сглажен навязчивый акцент" },
    @{ F=3800.0; BF=2100.0; BD=50.5; C=$cCyan;  Role="Верхняя середина: возвращены детали и разборчивость" },
    @{ F=6150.0; BF=4500.0; BD=42.5; C=$cCyan;  Role="Присутствие: выровнен провал без звона на 7.8 kHz" }
)
foreach ($pt in $ftPts) {
    $sVal = Get-FT1At $pt.F; $hVal = Get-HarmanAt $pt.F; $pVal = $sVal + (Get-EqAt $eqFT1 $pt.F)
    Draw-AutoDeltaArrow $g $pt.F $sVal $pVal $hVal $pt.BF $pt.BD $pt.Role $pt.C $padL $padT $plotW $plotH 35 80
}
$g.DrawString("FiiO FT1 — Music Reference (Бонус-профиль KB006x)", (New-Object System.Drawing.Font("Segoe UI Variable Display", 20, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 20)
$g.DrawString("Сравнение с эталоном Harman 2018 AE/OE (60 dB @ 500 Hz) | 7 полос, Preamp -6.2 dB (запас >= 2.08 dB), RMSE 1.50 dB", (New-Object System.Drawing.Font("Segoe UI Variable Text", 12)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 62)

$lx = $padL + 20; $ly = $padT + $plotH - 112
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(224, 16, 18, 24))), $lx, $ly, 390, 94)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $lx, $ly, 390, 94)
$legFT = @(
    @{ L="Harman 2018 AE/OE Target (ориентир)"; C=$cGreen; D=$true },
    @{ L="Stock FiiO FT1 (KB006x Avg L+R)"; C=$cStock; D=$false },
    @{ L="With EQ (доработанный 7-полосный)"; C=$cCyan; D=$false }
)
for ($k = 0; $k -lt 3; $k++) {
    $pen = New-Object System.Drawing.Pen $legFT[$k].C, 3.5
    if ($legFT[$k].D) { $pen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash }
    $cy = $ly + 19 + ($k * 28)
    $g.DrawLine($pen, ($lx + 14), $cy, ($lx + 48), $cy)
    $g.DrawString($legFT[$k].L, (New-Object System.Drawing.Font("Segoe UI Variable Text", 10.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($lx + 58), ($cy - 9))
}
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 1094, $plotW, 78)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 1094, $plotW, 78)
$g.DrawString("Итог (7 полос): убран избыточный бас (30-215 Hz) и горб 1.85 kHz, выровнены провалы 3.8 и 6.15 kHz без провала на 5.15 kHz и без горба на 8 kHz (Preamp -6.2 dB).", (New-Object System.Drawing.Font("Segoe UI Variable Text", 11.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 18), 1106)
$cv.Bmp.Save((Join-Path $imgDir "FiiO_FT1_Music_Reference.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()
Write-Host "Saved FiiO_FT1_Music_Reference.png"

Write-Host "All charts regenerated strictly from repo_jt1/measurements and repo_jt1/presets."
