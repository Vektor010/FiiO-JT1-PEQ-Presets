<div align="center">

<img src="assets/hero_banner.png" width="100%" alt="FiiO JT1 PEQ Presets — CS2, Daily & Music Reference"/>

# 🎧 FiiO / JadeAudio JT1 — PEQ Presets, Learning Hub & AI Knowledge Base

**Measurement-backed Parametric EQ profiles for FiiO JT1 + beginner learning system and AI agent training base**  
*Measurements: `GadgetryTech (KB006x Pinna Clone)` | Math: `RBJ Biquad` (48 / 96 / 192 kHz) | Target DAC/Amp: `Topping DX1 II` & `Equalizer APO`*

<br/>

[![Русский](https://img.shields.io/badge/Язык-Русский-A78BFA?style=for-the-badge&labelColor=080D18)](README.md)
[![English](https://img.shields.io/badge/Language-English-42DDF5?style=for-the-badge&labelColor=080D18)](README_EN.md)
[![For Beginners](https://img.shields.io/badge/Beginners-Guide-43D9A3?style=for-the-badge&labelColor=080D18)](docs/BEGINNER_GUIDE.md)
[![Interactive PEQ](https://img.shields.io/badge/Interactive-PEQ_Demo-00D4FF?style=for-the-badge&labelColor=080D18)](docs/index.html)
[![AI Knowledge Base](https://img.shields.io/badge/AI_Training-Knowledge_Base-FFA826?style=for-the-badge&labelColor=080D18)](docs/ai-training/AI_AGENT_GUIDE.md)

</div>

---

## 🌱 For Beginners

If you are new to frequency response (FR) graphs and Parametric EQ (PEQ), start with our visual guide ([`docs/BEGINNER_GUIDE.md`](docs/BEGINNER_GUIDE.md)) and interactive RBJ Biquad demo ([`docs/index.html`](docs/index.html)):

1. **Reading an FR Graph:** Left (`20 Hz`) is deep bass, right (`20 kHz`) is high treble. The dB axis shows **relative tonal balance** (normalized to `60 dB @ 500 Hz`), not real-world ear SPL.
2. **Choosing a Profile (no single preset is "best for everyone"):**
   - **CS2 / Competitive FPS:** [`presets/01_CS2_Competitive.txt`](presets/01_CS2_Competitive.txt) — reduces explosion masking (`95–110 Hz`) and restores footstep/reload clarity (`220 Hz`, `3.9 kHz`).
   - **Daily / Twitch / YouTube:** [`presets/02_Daily_Twitch_YouTube.txt`](presets/02_Daily_Twitch_YouTube.txt) — `Harman 2018` adapted for natural, fatigue-free voices.
   - **Music Reference:** [`presets/03_Music_Reference.txt`](presets/03_Music_Reference.txt) — `Harman 2018 AE/OE` target for balanced timbre, controlled sub-bass, and smooth treble.
   - **Universal / No-DAC / Low Gain (24/7):** [`presets/04_Universal_NoDAC_LowGain.txt`](presets/04_Universal_NoDAC_LowGain.txt) — **louder all-in-one profile (`Preamp: -4.5 dB`, `+3.5 dB` louder than Music Reference)** designed for users without a dedicated powerful DAC/amp (motherboard audio, laptop, Equalizer APO, or Low Gain mode), keeping warm punchy bass, clean vocals, and fatigue-free treble.
3. **Interactive Demo & Visual Lessons:** see [Preset Chart Cheat Sheet](images/edu/00_How_To_Read_Preset_Chart.png), [`images/edu/`](images/edu/01_How_To_Read_FR_and_Bands.png), and [`docs/index.html`](docs/index.html) (educational RBJ Biquad demo, not a new JT1 measurement).

<img src="images/edu/00_How_To_Read_Preset_Chart.png" width="100%" alt="Beginner cheat sheet: how to read preset charts"/>

---

## 🎛 Profile Comparison & Verified Math

<img src="images/04_Profiles_Comparison.png" width="100%" alt="Comparison of all three FiiO JT1 PEQ profiles"/>

Preamp values for `01–03` are strictly derived from the locked filters using this project's internal `2.0 dB` headroom methodology (`Preamp = -MaxBoost - 2.0 dB`). Profile `04` uses a lighter `+0.59 dB` clipping margin to maximize volume on onboard audio / Low Gain. See [`PEQ_METHODOLOGY.md`](PEQ_METHODOLOGY.md) and [`PRESET_CHANGE_POLICY.md`](PRESET_CHANGE_POLICY.md).

| Profile | File | Preamp | MaxBoost (48 / 96 / 192 kHz) | Clipping Margin |
| :--- | :--- | :--- | :--- | :--- |
| `01 CS2 Competitive` | [`01_CS2_Competitive.txt`](presets/01_CS2_Competitive.txt) (9 bands) | **`-4.0 dB`** | `+3.066 / +3.072 / +3.074 dB` | **`+0.934 / +0.928 / +0.926 dB`** |
| `02 Daily / Twitch / YouTube` | [`02_Daily_Twitch_YouTube.txt`](presets/02_Daily_Twitch_YouTube.txt) (8 bands) | **`-4.0 dB`** | `+2.839 / +2.839 / +2.839 dB` | **`+1.161 / +1.161 / +1.161 dB`** |
| `03 Music Reference` | [`03_Music_Reference.txt`](presets/03_Music_Reference.txt) (9 bands) | **`-4.0 dB`** | `+3.249 / +3.249 / +3.249 dB` | **`+0.751 / +0.751 / +0.751 dB`** |
| `04 Universal / No-DAC / Low Gain` | [`04_Universal_NoDAC_LowGain.txt`](presets/04_Universal_NoDAC_LowGain.txt) (5 bands) | **`-2.5 dB`** | `+1.994 / +1.910 / +1.883 dB` | **`+0.506 / +0.590 / +0.617 dB`** ([chart](images/04_Universal_NoDAC_LowGain.png)) |

<details>
<summary>📋 Ready-to-copy Equalizer APO configs (01–04 JT1 + FiiO FT1)</summary>

**01_CS2_Competitive.txt**
```text
Preamp: -4.0 dB
Filter 1: ON LSC Fc 85 Hz Gain -3.5 dB Q 0.71
Filter 2: ON PK Fc 108 Hz Gain -4.0 dB Q 1.05
Filter 3: ON PK Fc 215 Hz Gain 3.5 dB Q 1.8
Filter 4: ON PK Fc 340 Hz Gain 1.5 dB Q 1.7
Filter 5: ON PK Fc 2400 Hz Gain -1.6 dB Q 2.2
Filter 6: ON PK Fc 3800 Hz Gain 3.0 dB Q 2.1
Filter 7: ON PK Fc 4950 Hz Gain 1.4 dB Q 2.4
Filter 8: ON PK Fc 6150 Hz Gain -2.4 dB Q 3.2
Filter 9: ON HSC Fc 10000 Hz Gain 1.5 dB Q 0.71
```

**02_Daily_Twitch_YouTube.txt**
```text
Preamp: -4.0 dB
Filter 1: ON LSC Fc 45 Hz Gain 2.0 dB Q 0.71
Filter 2: ON PK Fc 108 Hz Gain -4.0 dB Q 1.05
Filter 3: ON PK Fc 215 Hz Gain 3.5 dB Q 1.8
Filter 4: ON PK Fc 340 Hz Gain 1.5 dB Q 1.7
Filter 5: ON PK Fc 2400 Hz Gain -1.4 dB Q 2.2
Filter 6: ON PK Fc 3800 Hz Gain 2.8 dB Q 2.1
Filter 7: ON PK Fc 4950 Hz Gain 1.2 dB Q 2.4
Filter 8: ON PK Fc 6150 Hz Gain -2.6 dB Q 3.2
```

**03_Music_Reference.txt**
```text
Preamp: -4.0 dB
Filter 1: ON LSC Fc 45 Hz Gain 3.5 dB Q 0.71
Filter 2: ON PK Fc 108 Hz Gain -4.0 dB Q 1.05
Filter 3: ON PK Fc 215 Hz Gain 3.5 dB Q 1.8
Filter 4: ON PK Fc 340 Hz Gain 1.5 dB Q 1.7
Filter 5: ON PK Fc 2400 Hz Gain -1.4 dB Q 2.2
Filter 6: ON PK Fc 3800 Hz Gain 2.8 dB Q 2.1
Filter 7: ON PK Fc 4950 Hz Gain 1.4 dB Q 2.4
Filter 8: ON PK Fc 6150 Hz Gain -2.4 dB Q 3.2
Filter 9: ON HSC Fc 10000 Hz Gain 1.5 dB Q 0.71
```

**04_Universal_NoDAC_LowGain.txt** *(loud 5-band 24/7 with bass & 10 kHz air)*
```text
Preamp: -2.5 dB
Filter 1: ON LSC Fc 50 Hz Gain 2.0 dB Q 0.71
Filter 2: ON PK Fc 110 Hz Gain -2.2 dB Q 1.0
Filter 3: ON PK Fc 215 Hz Gain 2.0 dB Q 1.6
Filter 4: ON PK Fc 6150 Hz Gain -2.0 dB Q 3.0
Filter 5: ON HSC Fc 10000 Hz Gain 2.0 dB Q 0.71
```

**FiiO_FT1_Music_Reference.txt** *(bonus)*
```text
Preamp: -1.8 dB
Filter 1: ON LSC Fc 175 Hz Gain -3.5 dB Q 0.71
Filter 2: ON PK Fc 1150 Hz Gain -1.5 dB Q 1.6
Filter 3: ON PK Fc 1850 Hz Gain -3.2 dB Q 1.8
Filter 4: ON PK Fc 3800 Hz Gain 1.4 dB Q 2.0
Filter 5: ON PK Fc 6150 Hz Gain 1.2 dB Q 2.4
Filter 6: ON PK Fc 7800 Hz Gain -2.5 dB Q 2.8
```

</details>

- **Why Preamp matters:** positive filter gains can push digital peaks past `0 dBFS` (clipping). Negative Preamp shifts the entire signal down without altering tonal balance. Changing Preamp from `-6.5 dB` to `-5.5 dB` only raises overall level by ~`1 dB` and reduces clipping margin without improving frequency balance.
- **Acoustic safeguards:** narrow resonance dips (`680 Hz`, `9.3 kHz`) are left unboosted; no EQ is applied above `8 kHz`; `KEMAR DF (KB006x)` is not a flat horizontal line; in Olive/Welti AES 2013–2015 tests, the **Sennheiser HD 518** was used as a neutralized virtual-headphone replicator rather than a target standard.
- **Bonus FiiO FT1 Profile:** [`presets/ft1/FiiO_FT1_Music_Reference.txt`](presets/ft1/FiiO_FT1_Music_Reference.txt) (6 bands, `Preamp -1.8 dB`, `RMSE 1.97 dB` on `KB006x`) + [chart](images/FiiO_FT1_Music_Reference.png) — loud low-preamp tuning (`>= +0.74 dB` clipping margin) with clean bass shelf (`175 Hz`), vocal smoothing (`1.85 kHz`), and `7.8 kHz` treble control.

---

## 🤖 AI Agent Training Knowledge Base

The [`docs/ai-training/`](docs/ai-training/AI_AGENT_GUIDE.md) directory provides a complete, headphone-agnostic 17-step workflow for future AI agents:
- Entry point: [`docs/ai-training/AI_AGENT_GUIDE.md`](docs/ai-training/AI_AGENT_GUIDE.md)
- Universal prompt template (no hardcoded JT1 filters): [`docs/ai-training/PROMPT_TEMPLATE_NEW_HEADPHONES.md`](docs/ai-training/PROMPT_TEMPLATE_NEW_HEADPHONES.md)

Verification script: [`verify_peq.py`](verify_peq.py) | Chart generator: [`scripts/generate_charts.ps1`](scripts/generate_charts.ps1).  
**Topping DX1 II note:** onboard PEQ is supported up to **`192 kHz`** (bypass occurs only above `192 kHz`). Real-world listening and hardware verification on `FiiO JT1 + Topping DX1 II`: `[NOT RUN]`.

---

<div align="center">

[![Telegram](https://img.shields.io/badge/Telegram-%40nexcorepc-080D18?style=for-the-badge&logo=telegram&logoColor=42DDF5)](https://t.me/nexcorepc/)
[![YouTube](https://img.shields.io/badge/YouTube-%40Skylake159-080D18?style=for-the-badge&logo=youtube&logoColor=FF2E93)](https://www.youtube.com/@Skylake159/videos)
[![Steam](https://img.shields.io/badge/Steam-159rus-080D18?style=for-the-badge&logo=steam&logoColor=A78BFA)](https://steamcommunity.com/id/159rus/)
[![GitHub](https://img.shields.io/badge/GitHub-Vektor010-080D18?style=for-the-badge&logo=github&logoColor=42DDF5)](https://github.com/Vektor010)

**⭐ If this repository helped your setup — drop a [Star](https://github.com/Vektor010/FiiO-JT1-PEQ-Presets/stargazers) and join our [Telegram](https://t.me/nexcorepc/) community!**

</div>
