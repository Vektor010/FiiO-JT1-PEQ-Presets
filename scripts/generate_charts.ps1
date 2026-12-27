$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing

$repoDir = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$profDir = "c:\Users\User\Documents\beta\jt1_final_profiles"
$measDir = Join-Path $profDir "measurements"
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

$freqs = New-Object System.Collections.Generic.List[double]
$stockNorm = New-Object System.Collections.Generic.List[double]
$hNorm = New-Object System.Collections.Generic.List[double]
for ($i = 0; $i -le 600; $i++) {
    $f = 20.0 * [Math]::Pow(1000.0, $i / 600.0)
    $freqs.Add($f)
    $stockNorm.Add((((Interp-FR $L $f) - $L500 + 60.0) + ((Interp-FR $R $f) - $R500 + 60.0)) / 2.0)
    $hNorm.Add((Interp-FR $H $f) - $H500 + 60.0)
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
$cStock   = [System.Drawing.Color]::FromArgb(115, 126, 148)

function New-Canvas([int]$W = 1440, [int]$H = 860) {
    $bmp = New-Object System.Drawing.Bitmap $W, $H
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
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
        $bFont = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
        $sFont = New-Object System.Drawing.Font("Segoe UI", 7.5)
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
    $fontAxis = New-Object System.Drawing.Font("Segoe UI", 9.5)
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

function Draw-Series($g, $xVals, $yVals, $color, [float]$width, [bool]$dashed, [int]$padL, [int]$padT, [int]$plotW, [int]$plotH, [double]$minDb, [double]$maxDb) {
    $pen = New-Object System.Drawing.Pen $color, $width
    if ($dashed) { $pen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash }
    $pts = New-Object System.Drawing.PointF[] $xVals.Count
    for ($i = 0; $i -lt $xVals.Count; $i++) {
        $x = $padL + ([Math]::Log10($xVals[$i]) - [Math]::Log10(20.0)) / ([Math]::Log10(20000.0) - [Math]::Log10(20.0)) * $plotW
        $v = [Math]::Max($minDb, [Math]::Min($maxDb, $yVals[$i]))
        $y = $padT + ($maxDb - $v) / ($maxDb - $minDb) * $plotH
        $pts[$i] = New-Object System.Drawing.PointF ([float]$x), ([float]$y)
    }
    $g.DrawLines($pen, $pts)
}

function Draw-Callout($g, [double]$freq, [double]$db, [double]$txFreq, [double]$txDb, [string]$text, $color, [int]$padL, [int]$padT, [int]$plotW, [int]$plotH, [double]$minDb, [double]$maxDb) {
    $fx = { param([double]$f) $padL + ([Math]::Log10($f) - [Math]::Log10(20.0)) / ([Math]::Log10(20000.0) - [Math]::Log10(20.0)) * $plotW }
    $dy = { param([double]$d) $padT + ($maxDb - $d) / ($maxDb - $minDb) * $plotH }
    $x0 = [float](& $fx $freq); $y0 = [float](& $dy $db)
    $x1 = [float](& $fx $txFreq); $y1 = [float](& $dy $txDb)
    $pen = New-Object System.Drawing.Pen $color, 1.5
    $g.DrawLine($pen, $x0, $y0, $x1, $y1)
    $g.FillEllipse((New-Object System.Drawing.SolidBrush $color), ($x0 - 4), ($y0 - 4), 8, 8)
    $font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $sz = $g.MeasureString($text, $font)
    $bw = $sz.Width + 12; $bh = $sz.Height + 6
    $bx = $x1 - ($bw / 2.0); $by = $y1 - ($bh / 2.0)
    $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(225, 16, 18, 24))), $bx, $by, $bw, $bh)
    $g.DrawRectangle($pen, $bx, $by, $bw, $bh)
    $g.DrawString($text, $font, (New-Object System.Drawing.SolidBrush $cWhite), ($bx + 6), ($by + 3))
}

# --- PART A: 3 Annotated Profile Charts ---
$profiles = @(
    @{
        File="01_CS2_Competitive.txt"; Img="01_CS2_Competitive.png"
        Title="FiiO JT1 — 01 CS2 Competitive (Игровой профиль)"
        Sub="Preamp: -7.0 dB | Запас: +2.094 dB @ 48 kHz | Цель: чёткие шаги и перезарядка без гула взрывов"
        Summary="Вывод: ослаблен гулкий бас (95-110 Hz), чтобы взрывы не заглушали тихие шаги. Подняты 220 Hz (+5.0 dB) и 3.9 kHz (+5.2 dB) для разборчивости, без резкости > 8 kHz."
        Callouts=@(
            @{ F=110;  D=67.3; TF=85;   TD=72.2; T="110 Hz -4.0 dB + LSC 95 -4.5 dB`nУбираем гул взрывов и гранат"; C=$cAmber },
            @{ F=220;  D=54.3; TF=230;  TD=45.0; T="220 Hz +5.0 dB (Q 1.6)`nВозвращаем телесность шагов и речи"; C=$cCyan },
            @{ F=2400; D=67.6; TF=1550; TD=71.8; T="2.4 kHz -1.5 dB`nМеньше резкости выстрелов"; C=$cPurple },
            @{ F=3900; D=65.7; TF=4200; TD=72.0; T="3.9 kHz +5.2 dB (Q 1.9)`nЧёткость шагов и перезарядки"; C=$cCyan },
            @{ F=5900; D=64.6; TF=7800; TD=69.5; T="5.9 kHz -1.5 dB`nКонтроль звона гильз (>8k не трогаем)"; C=$cRed }
        )
    },
    @{
        File="02_Daily_Twitch_YouTube.txt"; Img="02_Daily_Twitch_YouTube.png"
        Title="FiiO JT1 — 02 Daily / Twitch / YouTube (Повседневный профиль)"
        Sub="Preamp: -6.5 dB | Запас: +2.059 dB @ 48 kHz | Цель: живые голоса стримеров без усталости"
        Summary="Вывод: убрана 'бочка' на мужских голосах (110 Hz -5.8 dB), возвращена теплота речи (220 Hz +5.5 dB) и мягкая разборчивость (3.9 kHz +4.8 dB) для многочасовых стримов."
        Callouts=@(
            @{ F=110;  D=61.6; TF=85;   TD=72.2; T="110 Hz -5.8 dB (Q 1.1)`nУбираем бубнёж мужских голосов"; C=$cAmber },
            @{ F=220;  D=54.8; TF=230;  TD=45.0; T="220 Hz +5.5 dB (Q 1.6)`nЕстественная плотность голоса"; C=$cCyan },
            @{ F=2400; D=67.0; TF=1550; TD=71.8; T="2.4 kHz -2.0 dB`nМягкая речь без усталости"; C=$cPurple },
            @{ F=3900; D=65.3; TF=4200; TD=72.0; T="3.9 kHz +4.8 dB (Q 1.9)`nРазборчивость речи без крикливости"; C=$cCyan },
            @{ F=5900; D=64.6; TF=7800; TD=69.5; T="5.9 kHz -1.5 dB`nМягкие шипящие (с/ш) в микрофонах"; C=$cRed }
        )
    },
    @{
        File="03_Music_Reference.txt"; Img="03_Music_Reference.png"
        Title="FiiO JT1 — 03 Music Reference (Музыкальный профиль, Harman 2018)"
        Sub="Preamp: -7.3 dB | Запас: +2.050 dB @ 48 kHz | Цель: баланс, глубокий суббас и натуральные тембры"
        Summary="Вывод: сохранён глубокий суббас (70 Hz +1.0 dB), очищен мидбас (110 Hz -6.2 dB), восстановлены инструменты (220 Hz +6.0 dB) и детализация (4.0 kHz +5.5 dB) с опорой на Harman 2018."
        Callouts=@(
            @{ F=50;   D=65.2; TF=42;   TD=71.8; T="70 Hz LSC +1.0 dB`nДеликатная глубина суббаса"; C=$cCyan },
            @{ F=110;  D=61.2; TF=115;  TD=72.0; T="110 Hz -6.2 dB`nОчистка середины от гула"; C=$cAmber },
            @{ F=220;  D=55.3; TF=230;  TD=45.0; T="220 Hz +6.0 dB (Q 1.6)`nТелесность гитар и вокала"; C=$cCyan },
            @{ F=4000; D=66.6; TF=4200; TD=72.0; T="4.0 kHz +5.5 dB (Q 1.8)`nНатуральная детальность по Harman"; C=$cCyan },
            @{ F=5900; D=65.1; TF=7800; TD=69.5; T="5.9 kHz -1.0 dB`nКомфортные тарелки без сибилянтов"; C=$cRed }
        )
    }
)

$postCurves = @{}
foreach ($p in $profiles) {
    $eq = Parse-EQ (Join-Path $profDir $p.File)
    $post = New-Object System.Collections.Generic.List[double]
    for ($i = 0; $i -lt $freqs.Count; $i++) {
        $g = 0.0; foreach ($fl in $eq.Filters) { $g += Biquad-dB $fl.Type $fl.Fc $fl.Gain $fl.Q $freqs[$i] 48000.0 }
        $post.Add($stockNorm[$i] + $g)
    }
    $postCurves[$p.File] = $post

    $cv = New-Canvas 1440 860
    $g = $cv.G
    $padL = 80; $padR = 40; $padT = 90; $plotW = 1320; $plotH = 660
    Draw-FRGrid $g $padL $padT $plotW $plotH 35 75 5 $true
    Draw-Series $g $freqs $hNorm     $cGreen 2.2 $true  $padL $padT $plotW $plotH 35 75
    Draw-Series $g $freqs $stockNorm $cStock 2.2 $false $padL $padT $plotW $plotH 35 75
    Draw-Series $g $freqs $post      $cCyan  3.2 $false $padL $padT $plotW $plotH 35 75

    foreach ($c in $p.Callouts) {
        Draw-Callout $g $c.F $c.D $c.TF $c.TD $c.T $c.C $padL $padT $plotW $plotH 35 75
    }

    $g.DrawString($p.Title, (New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 18)
    $g.DrawString($p.Sub, (New-Object System.Drawing.Font("Segoe UI", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)

    # Legend bottom-left
    $lx = $padL + 16; $ly = $padT + $plotH - 94
    $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(220, 16, 18, 24))), $lx, $ly, 320, 80)
    $g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $lx, $ly, 320, 80)
    $legItems = @(
        @{ L="Harman 2018 AE/OE Target"; C=$cGreen; D=$true },
        @{ L="FiiO JT1 Сток (KB006x Avg)"; C=$cStock; D=$false },
        @{ L="FiiO JT1 + PEQ (Итоговая АЧХ)"; C=$cCyan; D=$false }
    )
    for ($k = 0; $k -lt 3; $k++) {
        $pen = New-Object System.Drawing.Pen $legItems[$k].C, 3
        if ($legItems[$k].D) { $pen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash }
        $cy = $ly + 16 + ($k * 24)
        $g.DrawLine($pen, ($lx + 12), $cy, ($lx + 42), $cy)
        $g.DrawString($legItems[$k].L, (New-Object System.Drawing.Font("Segoe UI", 9.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($lx + 50), ($cy - 8))
    }

    # Footer summary box
    $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 790, $plotW, 52)
    $g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 790, $plotW, 52)
    $g.DrawString($p.Summary, (New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 14), 806)

    $cv.Bmp.Save((Join-Path $imgDir $p.Img), [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose(); $cv.Bmp.Dispose()
    Write-Host "Saved $($p.Img)"
}

# --- PART B: 04_Profiles_Comparison.png ---
$cv = New-Canvas 1440 860; $g = $cv.G
$padL = 80; $padT = 90; $plotW = 1320; $plotH = 660
Draw-FRGrid $g $padL $padT $plotW $plotH 35 75 5 $true
Draw-Series $g $freqs $hNorm $cGreen 2.0 $true $padL $padT $plotW $plotH 35 75
Draw-Series $g $freqs $stockNorm $cStock 1.8 $false $padL $padT $plotW $plotH 35 75
Draw-Series $g $freqs $postCurves["01_CS2_Competitive.txt"] $cAmber 2.8 $false $padL $padT $plotW $plotH 35 75
Draw-Series $g $freqs $postCurves["02_Daily_Twitch_YouTube.txt"] $cPurple 2.8 $false $padL $padT $plotW $plotH 35 75
Draw-Series $g $freqs $postCurves["03_Music_Reference.txt"] $cCyan 3.0 $false $padL $padT $plotW $plotH 35 75

$g.DrawString("Сравнение трёх итоговых профилей FiiO JT1 (PEQ)", (New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 18)
$g.DrawString("Все кривые нормализованы 60.0 dB @ 500 Hz | Каждый профиль решает свою задачу — универсального 'лучшего для всех' нет", (New-Object System.Drawing.Font("Segoe UI", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)

$lx = $padL + 16; $ly = $padT + $plotH - 142
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(220, 16, 18, 24))), $lx, $ly, 380, 128)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $lx, $ly, 380, 128)
$compLeg = @(
    @{ L="Harman 2018 AE/OE Target"; C=$cGreen; D=$true },
    @{ L="FiiO JT1 Сток (до PEQ)"; C=$cStock; D=$false },
    @{ L="01 CS2 Competitive (Preamp -7.0 dB, меньше баса)"; C=$cAmber; D=$false },
    @{ L="02 Daily / Twitch / YT (Preamp -6.5 dB, мягкая речь)"; C=$cPurple; D=$false },
    @{ L="03 Music Reference (Preamp -7.3 dB, Harman 2018)"; C=$cCyan; D=$false }
)
for ($k = 0; $k -lt 5; $k++) {
    $pen = New-Object System.Drawing.Pen $compLeg[$k].C, 3
    if ($compLeg[$k].D) { $pen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash }
    $cy = $ly + 16 + ($k * 23)
    $g.DrawLine($pen, ($lx + 12), $cy, ($lx + 42), $cy)
    $g.DrawString($compLeg[$k].L, (New-Object System.Drawing.Font("Segoe UI", 9.0)), (New-Object System.Drawing.SolidBrush $cWhite), ($lx + 50), ($cy - 8))
}
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 790, $plotW, 52)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 790, $plotW, 52)
$g.DrawString("Как выбрать: играете в шутеры (CS2) -> 01 | смотрите стримы/YouTube и общаетесь -> 02 | слушаете музыку -> 03.", (New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 14), 806)
$cv.Bmp.Save((Join-Path $imgDir "04_Profiles_Comparison.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()
Write-Host "Saved 04_Profiles_Comparison.png"

# --- PART C: Educational Diagrams (images/edu/) ---

# EDU 1: How to Read FR & 8 Frequency Bands
$cv = New-Canvas 1440 860; $g = $cv.G
$padL = 80; $padT = 90; $plotW = 1320; $plotH = 540
Draw-FRGrid $g $padL $padT $plotW $plotH 35 75 5 $true
Draw-Series $g $freqs $hNorm $cGreen 2.5 $true $padL $padT $plotW $plotH 35 75
Draw-Series $g $freqs $stockNorm $cAmber 3.0 $false $padL $padT $plotW $plotH 35 75
Draw-Callout $g 500 60 360 66 "Ось X: Частота (Hz)`nСлева бас, справа высокие" $cWhite $padL $padT $plotW $plotH 35 75
Draw-Callout $g 110 67.4 100 72 "Выше целевой линии:`nэтого диапазона слишком много" $cAmber $padL $padT $plotW $plotH 35 75
Draw-Callout $g 220 50.4 230 43 "Ниже целевой линии:`nэтого диапазона не хватает" $cCyan $padL $padT $plotW $plotH 35 75
$g.DrawString("Урок 1: Как читать график АЧХ и частотные диапазоны", (New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 18)
$g.DrawString("График показывает баланс громкости разных частот (dB от 20 Hz до 20 kHz), а не общую громкость в ушах", (New-Object System.Drawing.Font("Segoe UI", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)

$bandCards = @(
    @{ T="Sub-bass (20-60 Hz)"; D="Глубина, саб-фундамент, дрожь баса" },
    @{ T="Bass (60-250 Hz)"; D="Удар, масса, плотность бочки" },
    @{ T="Lower Mids (250-500 Hz)"; D="Телесность, теплота голоса и гитар" },
    @{ T="Midrange (500-2000 Hz)"; D="Основа голосов и инструментов" },
    @{ T="Upper Mids (2-4 kHz)"; D="Разборчивость речи и присутствие" },
    @{ T="Presence (4-6 kHz)"; D="Атака, детали, локализация шагов" },
    @{ T="Treble (6-10 kHz)"; D="Яркость, тарелки, свистящие (с/ш)" },
    @{ T="Air (10-20 kHz)"; D="Воздух, ощущение пространства" }
)
for ($i = 0; $i -lt 8; $i++) {
    $col = $i % 4; $row = [int][Math]::Floor($i / 4)
    $bx = $padL + ($col * 334); $by = 668 + ($row * 74)
    $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $bx, $by, 322, 64)
    $g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $bx, $by, 322, 64)
    $g.DrawString($bandCards[$i].T, (New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cCyan), ($bx + 10), ($by + 8))
    $g.DrawString($bandCards[$i].D, (New-Object System.Drawing.Font("Segoe UI", 8.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($bx + 10), ($by + 30))
}
$g.DrawString("Важно: границы диапазонов условны, а восприятие зависит от соседних частот, модели наушников и конкретной записи.", (New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Italic)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 822)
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
Draw-Series $g $freqs $qWide $cCyan   3.0 $false $padL $padT $plotW $plotH -10 10
Draw-Series $g $freqs $qMid  $cGreen  3.0 $false $padL $padT $plotW $plotH -10 10
Draw-Series $g $freqs $qNarr $cAmber  3.0 $false $padL $padT $plotW $plotH -10 10
Draw-Series $g $freqs $cutC  $cRed    3.0 $false $padL $padT $plotW $plotH -10 10
Draw-Callout $g 1000 6.0 1000 8.6 "Frequency = 1000 Hz (центр)`nGain = +6.0 dB (высота)" $cWhite $padL $padT $plotW $plotH -10 10
Draw-Callout $g 500 3.0 340 5.5 "Q = 0.7 (широкий купол)`nЗахватывает много частот" $cCyan $padL $padT $plotW $plotH -10 10
Draw-Callout $g 1080 3.2 2600 4.5 "Q = 6.0 (узкая игла)`nТочечный пик, риск при промахе" $cAmber $padL $padT $plotW $plotH -10 10
Draw-Callout $g 220 -6.0 220 -8.5 "Отрицательный Gain (-6.0 dB)`nОслабляет лишний гул" $cRed $padL $padT $plotW $plotH -10 10
$g.DrawString("Урок 2: Что такое Frequency, Gain и Q Factor (реальные кривые RBJ Biquad)", (New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 18)
$g.DrawString("Три главных параметра каждого фильтра параметрического эквалайзера (PEQ)", (New-Object System.Drawing.Font("Segoe UI", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 715, $plotW, 80)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 715, $plotW, 80)
$g.DrawString("• Frequency (Hz) — ГДЕ работает фильтр (например, 110 Hz = мидбас).`n• Gain (dB) — НАСКОЛЬКО сильнее (+) или тише (-) сделать этот участок.`n• Q Factor — НАСКОЛЬКО широкой или узкой будет полоса (Q 0.7-1.6 = плавно, Q > 4 = очень узко).", (New-Object System.Drawing.Font("Segoe UI", 9.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 14), 725)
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
Draw-Series $g $freqs $lscList $cAmber 3.2 $false $padL $padT $plotW $plotH -10 10
Draw-Series $g $freqs $pkList  $cCyan  3.2 $false $padL $padT $plotW $plotH -10 10
Draw-Series $g $freqs $hscList $cGreen 3.2 $false $padL $padT $plotW $plotH -10 10
Draw-Callout $g 35 -4.3 55 -7.5 "Low Shelf (LSC 95 Hz -4.5 dB)`nОпускает весь низ ниже порога" $cAmber $padL $padT $plotW $plotH -10 10
Draw-Callout $g 1000 5.0 1000 7.8 "Peak (PK 1000 Hz +5.0 dB)`nМеняет только выбранный горб/провал" $cCyan $padL $padT $plotW $plotH -10 10
Draw-Callout $g 12000 3.9 9000 7.2 "High Shelf (HSC 6000 Hz +4.0 dB)`nПоднимает весь верх выше порога" $cGreen $padL $padT $plotW $plotH -10 10
$g.DrawString("Урок 3: Типы фильтров — Peak (PK), Low Shelf (LSC) и High Shelf (HSC)", (New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 18)
$g.DrawString("Почему в PEQ используют разные формы фильтров вместо одинаковых полос", (New-Object System.Drawing.Font("Segoe UI", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 715, $plotW, 80)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 715, $plotW, 80)
$g.DrawString("• Peak (PK) — точечная коррекция (горб на 110 Hz или провал на 220 Hz / 3.9 kHz).`n• Low Shelf (LSC) — плавная 'полка' для всего баса сразу (в CS2 убирает взрывы, в Music добавляет глубину).`n• High Shelf (HSC) — 'полка' для всех высоких частот (в профилях JT1 не используется, т.к. >8 kHz не трогаем).", (New-Object System.Drawing.Font("Segoe UI", 9.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 14), 725)
$cv.Bmp.Save((Join-Path $eduDir "03_Filter_Types_PK_LSC_HSC.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()

# EDU 4: Preamp & Clipping Audit
$cv = New-Canvas 1440 860; $g = $cv.G
$padL = 80; $padT = 90; $plotW = 1320; $plotH = 560
Draw-FRGrid $g $padL $padT $plotW $plotH -10 8 2 $false
$eqMusic = Parse-EQ (Join-Path $profDir "03_Music_Reference.txt")
$tfRaw = New-Object System.Collections.Generic.List[double]
$tfOld = New-Object System.Collections.Generic.List[double]
$tfNew = New-Object System.Collections.Generic.List[double]
$zeroLine = New-Object System.Collections.Generic.List[double]
foreach ($f in $freqs) {
    $sum = 0.0; foreach ($fl in $eqMusic.Filters) { $sum += Biquad-dB $fl.Type $fl.Fc $fl.Gain $fl.Q $f 48000.0 }
    $tfRaw.Add($sum)
    $tfOld.Add($sum - 6.5)
    $tfNew.Add($sum - 7.3)
    $zeroLine.Add(0.0)
}
# Clipping zone above 0 dBFS
$yZero = $padT + (8.0 - 0.0) / 18.0 * $plotH
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(35, 255, 70, 90))), $padL, $padT, $plotW, ($yZero - $padT))
Draw-Series $g $freqs $zeroLine $cRed   2.0 $true  $padL $padT $plotW $plotH -10 8
Draw-Series $g $freqs $tfRaw    $cRed   2.8 $false $padL $padT $plotW $plotH -10 8
Draw-Series $g $freqs $tfOld    $cAmber 2.5 $true  $padL $padT $plotW $plotH -10 8
Draw-Series $g $freqs $tfNew    $cCyan  3.0 $false $padL $padT $plotW $plotH -10 8
Draw-Callout $g 4000 5.25 1800 6.2 "Без Preamp: +5.25 dB выше 0 dBFS!`nЦифровой клиппинг (хрип и искажения)" $cRed $padL $padT $plotW $plotH -10 8
Draw-Callout $g 4000 -1.25 5600 1.4 "Preamp -6.5 dB (старый)`nЗапас только +1.25 dB" $cAmber $padL $padT $plotW $plotH -10 8
Draw-Callout $g 4000 -2.05 5600 -3.8 "Preamp -7.3 dB (утверждённый)`nЗапас +2.05 dB по методологии" $cCyan $padL $padT $plotW $plotH -10 8
$g.DrawString("Урок 4: Зачем нужен Preamp, как работает запас 2 dB и почему это не тональный баланс", (New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 18)
$g.DrawString("Пример на кривой фильтров 03_Music_Reference | Положительный буст +5.25 dB требует Preamp -7.3 dB", (New-Object System.Drawing.Font("Segoe UI", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 695, $plotW, 140)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 695, $plotW, 140)
$g.DrawString("1. Preamp двигает ВСЮ кривую вверх/вниз целиком (не меняя форму баланса частот). Изменение с -6.5 на -5.5 dB даёт +1 dB громкости, но не улучшает звук.`n2. Передаточная функция показывает цифровой уровень до ЦАП, а не реальный SPL на ушах (реальную громкость задаёт усилитель Topping DX1 II).`n3. Формула проекта: Preamp = -MaxBoost - 2.0 dB. Запас 2.0 dB защищает от межсэмпловых пиков (ISP) в YouTube, MP3 и играх.`n4. Если стало тише — не меняйте фильтры и Preamp! Проверьте громкость Windows, плеера, выход (3.5 vs 4.4 mm) и Low/High Gain на ЦАП.", (New-Object System.Drawing.Font("Segoe UI", 9.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 14), 708)
$cv.Bmp.Save((Join-Path $eduDir "04_Preamp_and_Clipping_Audit.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()

# EDU 5: Raw -> Filters -> Corrected Pipeline
$cv = New-Canvas 1440 820; $g = $cv.G
$padL = 80; $padT = 90; $plotW = 1320; $plotH = 560
Draw-FRGrid $g $padL $padT $plotW $plotH 35 75 5 $false
$eqCurve60 = New-Object System.Collections.Generic.List[double]
foreach ($v in $tfRaw) { $eqCurve60.Add(60.0 + $v) }
Draw-Series $g $freqs $hNorm     $cGreen 2.0 $true  $padL $padT $plotW $plotH 35 75
Draw-Series $g $freqs $stockNorm $cStock 2.2 $false $padL $padT $plotW $plotH 35 75
Draw-Series $g $freqs $eqCurve60 $cAmber 2.4 $true  $padL $padT $plotW $plotH 35 75
Draw-Series $g $freqs $postCurves["03_Music_Reference.txt"] $cCyan 3.2 $false $padL $padT $plotW $plotH 35 75
Draw-Callout $g 110 67.4 85 71.5 "Шаг 1: Сток JT1`nГорб +6 dB @ 110 Hz, провал -8.3 dB @ 220 Hz" $cStock $padL $padT $plotW $plotH 35 75
Draw-Callout $g 220 64.4 310 68.5 "Шаг 2: Кривая PEQ (+60 dB)`nОслабляет горбы и поднимает широкие провалы" $cAmber $padL $padT $plotW $plotH 35 75
Draw-Callout $g 4000 66.6 4600 71.5 "Шаг 3: Сток + PEQ = Итог`nРовный баланс близко к Harman 2018" $cCyan $padL $padT $plotW $plotH 35 75
$g.DrawString("Урок 5: Как исходная АЧХ превращается в скорректированную", (New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)), (New-Object System.Drawing.SolidBrush $cWhite), $padL, 18)
$g.DrawString("Сложение: Исходная АЧХ наушников (серая) + Фильтры PEQ (оранжевая) = Итоговый звук (голубая)", (New-Object System.Drawing.Font("Segoe UI", 10.5)), (New-Object System.Drawing.SolidBrush $cMuted), $padL, 50)
$g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(26, 30, 40))), $padL, 695, $plotW, 100)
$g.DrawRectangle((New-Object System.Drawing.Pen $cBorder, 1), $padL, 695, $plotW, 100)
$g.DrawString("• Почему не копируем Harman на 100%? Узкий провал 680 Hz (0.31 oct) и провал 9.3 kHz (0.20 oct) — это резонансы корпуса и пинны стенда.`n  Их нельзя 'затыкать' эквалайзером: это создаст искажения и окрас на реальной голове.`n• Поэтому мы исправляем только широкие подтверждённые отклонения (110 Hz, 220 Hz, 3.9-4.0 kHz) и сохраняем естественные тембры.", (New-Object System.Drawing.Font("Segoe UI", 9.5)), (New-Object System.Drawing.SolidBrush $cWhite), ($padL + 14), 708)
$cv.Bmp.Save((Join-Path $eduDir "05_Raw_to_Corrected_Pipeline.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $cv.Bmp.Dispose()

Write-Host "All educational & profile charts generated successfully."
