<div align="center">

<img src="assets/hero_banner.png" width="100%" alt="FiiO JT1 PEQ Presets — Harman 2018, Bass & CS2 Footsteps"/>

# 🎧 FiiO / JadeAudio JT1 — Ultimate PEQ Presets & Audio Guide

**Measurement-based Parametric EQ (PEQ) presets for FiiO JT1 + beginner-friendly audio guide**  
*Eliminate mid-bass mud, restore natural vocals for Twitch/Discord, pinpoint CS2 footsteps, and unlock the 50mm drivers on Topping DX1 II or Equalizer APO.*

<br/>

[![Русский](https://img.shields.io/badge/Язык-Русский-A78BFA?style=for-the-badge&labelColor=080D18)](README.md)
[![English](https://img.shields.io/badge/Language-English-42DDF5?style=for-the-badge&labelColor=080D18)](README_EN.md)
[![Release](https://img.shields.io/badge/Version-v2.0.0-43D9A3?style=for-the-badge&labelColor=080D18)](#-3-presets-for-3-save-slots)
[![Headphones](https://img.shields.io/badge/Headphones-FiiO_JT1-568CFF?style=for-the-badge&labelColor=080D18)](#-stock-fiio-jt1-flaws--fixes)
[![DAC](https://img.shields.io/badge/DAC-Topping_DX1_II-42DDF5?style=for-the-badge&labelColor=080D18)](#-setup-topping-dx1-ii--equalizer-apo)
[![License: MIT](https://img.shields.io/badge/License-MIT-568CFF?style=for-the-badge&labelColor=080D18)](#)

</div>

---

## 🔍 Stock FiiO JT1 Flaws & Fixes

Based on averaged **FiiO x JadeAudio JT1 (AVG)** measurements on [gadgetrytech.squig.link](https://gadgetrytech.squig.link/headsets/?share=Harman_2018_Target,FiiO_JT1) vs. the **Harman 2018 Target**:

| Frequency | Stock Issue | How It Sounds | How We Fixed It |
| :--- | :--- | :--- | :--- |
| **`80–130 Hz`** | **+6–7 dB mid-bass hump** | Boomy/boxy sound masking vocals & footsteps | Cut **`-5 to -6.4 dB`** around `120–130 Hz` |
| **`200–250 Hz`** | **-6 dB lower-mid dip** | Thin, slightly recessed voices | Boosted **`+7.5 to +8.7 dB`** at `220 Hz` |
| **`670–690 Hz`** | **Narrow -4–5 dB dip** | Reduced vocal body | Filled **`+4 to +4.8 dB`** at `690 Hz` |
| **`3.5–4.5 kHz`** | **Presence dip** | Softer CS2 footsteps & detail | Boosted **`+6.5 to +8.5 dB`** at `3800 Hz` |

---

## 🎬 Preset Comparison Preview (GIF)

<div align="center">
<img src="assets/eq_presets_preview.gif" width="90%" alt="FiiO JT1 EQ Presets Comparison GIF"/>
</div>

---

## 🎶 3 Presets for 3 Save Slots

All presets are in [`/presets`](./presets/) (<= 10 bands, ready for **Topping DX1 II** / **Topping Tune** and **Equalizer APO**).

1. **[`1_FiiO_JT1_Twitch_Harman.txt`](./presets/1_FiiO_JT1_Twitch_Harman.txt)** — **Twitch / YouTube / All-Rounder** (Harman 2018 Target from `20 Hz` to `6 kHz`).
   <details><summary>Show Graph</summary><img src="images/1_twitch_harman.png" width="100%" alt="Preset 1 Graph"/></details>
2. **[`2_FiiO_JT1_Bass_Music.txt`](./presets/2_FiiO_JT1_Bass_Music.txt)** — **Bass / Music** (Clean mids + wide `LSC 85 Hz +4.5 dB` sub-bass shelf without `125 Hz` mud).
   <details><summary>Show Graph</summary><img src="images/2_bass_music.png" width="100%" alt="Preset 2 Graph"/></details>
3. **[`3_FiiO_JT1_CS2_Steps.txt`](./presets/3_FiiO_JT1_CS2_Steps.txt)** — **CS2 / FPS Footsteps** (Cuts distracting `< 140 Hz` boom, boosts `3.8 kHz` footstep clarity).
   <details><summary>Show Graph</summary><img src="images/3_cs2_steps.png" width="100%" alt="Preset 3 Graph"/></details>

---

## 🚀 Setup: Topping DX1 II & Equalizer APO

- **Topping DX1 II (WebHID):** Set Windows audio format to **`24-bit, 96000 Hz`** (`192/384 kHz` automatically bypasses Topping's hardware DSP!), open [home.toppingaudio.com](https://home.toppingaudio.com/), enable **PEQ: ON**, and save the 3 files into Profiles 1–3.
- **Equalizer APO:** Download from [SourceForge](https://sourceforge.net/projects/equalizerapo/), select your DAC in Configurator, reboot, and paste the chosen preset into `C:\Program Files\EqualizerAPO\config\config.txt`.

---

## 🏷️ Search Tags (Topics)

`fiio-jt1` · `jadeaudio-jt1` · `peq-presets` · `parametric-eq` · `equalizer-apo` · `topping-dx1-ii` · `topping-webhid` · `topping-tune` · `harman-target` · `squiglink` · `autoeq` · `cs2-sound` · `gaming-audio` · `footsteps-eq` · `audiophile-guide` · `nexcorepc` · `vektor010`

---

<div align="center">

[![Telegram](https://img.shields.io/badge/Telegram-%40nexcorepc-080D18?style=for-the-badge&logo=telegram&logoColor=42DDF5)](https://t.me/nexcorepc/)
[![YouTube](https://img.shields.io/badge/YouTube-%40Skylake159-080D18?style=for-the-badge&logo=youtube&logoColor=FF2E93)](https://www.youtube.com/@Skylake159/videos)
[![Steam](https://img.shields.io/badge/Steam-159rus-080D18?style=for-the-badge&logo=steam&logoColor=A78BFA)](https://steamcommunity.com/id/159rus/)
[![GitHub](https://img.shields.io/badge/GitHub-Vektor010-080D18?style=for-the-badge&logo=github&logoColor=42DDF5)](https://github.com/Vektor010)

**⭐ If this repository helped your setup — drop a [Star](https://github.com/Vektor010/FiiO-JT1-PEQ-Presets/stargazers) and join our [Telegram](https://t.me/nexcorepc/) community!**

</div>

<p align="center">Released under the <a href="LICENSE"><b>MIT License</b></a>.</p>
