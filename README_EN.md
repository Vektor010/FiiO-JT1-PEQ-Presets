<div align="center">

<img src="assets/hero_banner.png" width="100%" alt="FiiO JT1 PEQ Presets — CS2, Daily & Music Reference"/>

# 🎧 FiiO / JadeAudio JT1 — Verified PEQ Presets & Acoustic Audit

**Measurement-backed Parametric EQ profiles for FiiO JT1**  
*Measurements: `GadgetryTech (KB006x Pinna Clone)` | Math: `RBJ Biquad` (48 / 96 / 192 kHz) | Target DAC/Amp: `Topping DX1 II` & `Equalizer APO`*

<br/>

[![Русский](https://img.shields.io/badge/Язык-Русский-A78BFA?style=for-the-badge&labelColor=080D18)](README.md)
[![English](https://img.shields.io/badge/Language-English-42DDF5?style=for-the-badge&labelColor=080D18)](README_EN.md)
[![Version](https://img.shields.io/badge/Version-v3.0.0-43D9A3?style=for-the-badge&labelColor=080D18)](#-3-final-peq-profiles)

</div>

---

## 🎯 Architecture & Target Philosophy

- **`01_CS2_Competitive.txt`** — Dedicated competitive FPS tuning (not a copy of Harman or KEMAR DF): reduces subbass/midbass explosion masking while restoring `220 Hz` and `3.9 kHz` clarity without gunshot harshness.
- **`02_Daily_Twitch_YouTube.txt`** — `Harman 2018 AE/OE` adapted for long-term fatigue-free speech, streams, and videos.
- **`03_Music_Reference.txt`** — `Harman 2018 AE/OE` reference for controlled subbass, clean lower mids, natural vocal/instrument timbre, and smooth treble.

### Acoustic Safeguards Applied:
- **No narrow-notch overcompensation:** the narrow cup resonance dip at `680 Hz` (`-6.16 dB`, half-width `0.31 oct`, `Q ~ 4.60`) and the narrow treble dip at `9300 Hz` (`-13.33 dB`, `0.20 oct`, `Q ~ 7.16`) are left unboosted.
- **No EQ above `8 kHz`:** high-frequency pinna/cup shifts create up to `+5.62 dB` L/R variance at `10 kHz` on `KB006x`.
- **No blind L/R channel compensation** from a single rig sample.
- **Target curve notes:** `KEMAR DF (KB006x)` is **not** a flat horizontal line (it includes pinna/ear-canal gain around `2.5–3 kHz`). In Olive/Welti AES 2013–2015 research, the **Sennheiser HD 518** served as a neutralized virtual-headphone replicator platform for blind A/B tests, not as a sound target itself.

---

## 🎛 3 Final PEQ Profiles

| Profile | File | Preamp | MaxBoost (48 kHz) | Clipping Margin (48/96/192 kHz) |
| :--- | :--- | :--- | :--- | :--- |
| `01 CS2 Competitive` | [`01_CS2_Competitive.txt`](presets/01_CS2_Competitive.txt) | `-7.0 dB` | `+4.906 dB @ 3904.2 Hz` | `+2.094 / +2.113 / +2.117 dB` |
| `02 Daily / Twitch / YouTube` | [`02_Daily_Twitch_YouTube.txt`](presets/02_Daily_Twitch_YouTube.txt) | `-6.5 dB` | `+4.441 dB @ 3910.9 Hz` | `+2.059 / +2.081 / +2.086 dB` |
| `03 Music Reference` | [`03_Music_Reference.txt`](presets/03_Music_Reference.txt) | `-7.3 dB` | `+5.250 dB @ 4006.6 Hz` | `+2.050 / +2.066 / +2.070 dB` |

Preamp values are strictly derived from the locked filters using this project's internal 2.0 dB headroom methodology (`Preamp = -MaxBoost - 2.0 dB`); see [`PEQ_METHODOLOGY.md`](PEQ_METHODOLOGY.md) and [`PRESET_CHANGE_POLICY.md`](PRESET_CHANGE_POLICY.md).  
Verification script: [`verify_peq.py`](verify_peq.py).  
Note: Topping DX1 II supports onboard PEQ up to **192 kHz** (bypass occurs only above 192 kHz). Real-world listening and hardware verification on your specific unit remain essential.
