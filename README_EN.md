<p align="right">
  <a href="README.md"><b>🇷🇺 Русский</b></a> &bull; <b>🇺🇸 English</b>
</p>

<div align="center">

# 🎧 FiiO / JadeAudio JT1 — PEQ Presets (v2.0)

[![Release](https://img.shields.io/badge/Release-v2.0.0-10B981?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Vektor010/FiiO-JT1-PEQ-Presets/releases/latest)
[![Telegram](https://img.shields.io/badge/Telegram-NexCore_PC-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/nexcorepc)
[![FiiO](https://img.shields.io/badge/Headphones-FiiO_JT1-black?style=for-the-badge)](https://www.fiio.com/)
[![Topping](https://img.shields.io/badge/DAC-Topping_DX1_II-blue?style=for-the-badge)](https://home.toppingaudio.com/)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](#)

*Measurement-based Parametric EQ (PEQ) presets for **Topping DX1 II** (3 hardware save slots) and **Equalizer APO**, tuned from **FiiO x JadeAudio JT1** measurements on `GadgetryTech (KB006x)`.*

</div>

---

## 📊 What Measurements Revealed (Why Old Presets Were Replaced)

Based on the averaged **FiiO x JadeAudio JT1 (AVG)** measurement on [gadgetrytech.squig.link](https://gadgetrytech.squig.link/headsets/?share=Harman_2018_Target,FiiO_JT1) vs. the **Harman 2018 Target**, the stock tuning has 4 main issues:

1. **Mid-bass hump (`80–130 Hz`, +6–7 dB above Harman)** — adds mud/boom that masks vocals and game cues.
2. **Deep lower-midrange dip (`200–250 Hz`, ~-6 dB)** — makes voices sound thin or recessed.
3. **Narrow `670–690 Hz` dip** — reduces vocal body.
4. **Presence region dip (`3.5–4.5 kHz`)** — reduces clarity of **CS2 footsteps**, reloads, and speech articulation.

*(Narrow dips above `8.4 kHz` are left untouched intentionally to avoid ear-canal resonance ringing).*

---

## 🎶 3 Presets (for 3 Hardware Slots)

All presets are in [`/presets`](./presets/) (<= 10 bands, compatible with **Topping DX1 II** / **Topping Tune** and **Equalizer APO**).

### 1. [`1_FiiO_JT1_Twitch_Harman.txt`](./presets/1_FiiO_JT1_Twitch_Harman.txt) — Twitch / YouTube / All-Rounder
Aligns the JT1 closely to the **Harman 2018 Target** from `20 Hz` to `6 kHz` for clean, natural voices and zero fatigue.

![Preset 1 Graph - Twitch & Harman 2018](./images/1_twitch_harman.png)

### 2. [`2_FiiO_JT1_Bass_Music.txt`](./presets/2_FiiO_JT1_Bass_Music.txt) — Bass / Music
Keeps the clean midrange and presence while adding a wide **`LSC 85 Hz +4.5 dB`** sub-bass shelf without `125 Hz` mud.

![Preset 2 Graph - Bass & Music](./images/2_bass_music.png)

### 3. [`3_FiiO_JT1_CS2_Steps.txt`](./presets/3_FiiO_JT1_CS2_Steps.txt) — CS2 / FPS Footsteps
Cuts distracting low-end below `140 Hz`, keeps teammate comms clear (`220` / `690 Hz`), and boosts the `3.8 kHz` footstep zone (`+8.5 dB`) while taming `5.8 kHz` sharpness.

![Preset 3 Graph - CS2 Footsteps](./images/3_cs2_steps.png)

---

## 🚀 Quick Setup

* **Topping DX1 II (WebHID):** Set Windows audio format to **`24-bit, 96000 Hz`** (important: `192/384 kHz` bypasses Topping's hardware DSP), open [home.toppingaudio.com](https://home.toppingaudio.com/), enable **PEQ: ON**, and import the 3 files into Profiles 1–3.
* **Equalizer APO:** Install from [SourceForge](https://sourceforge.net/projects/equalizerapo/), select your output device in Configurator, reboot, and paste the chosen preset into `C:\Program Files\EqualizerAPO\config\config.txt`.
