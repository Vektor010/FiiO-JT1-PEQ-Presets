<p align="right">
  <a href="README.md"><b>🇷🇺 Русский</b></a> &bull; <b>🇺🇸 English</b>
</p>

<div align="center">

# 🎧 FiiO / JadeAudio JT1 — Ultimate PEQ Presets

[![Release](https://img.shields.io/badge/Release-v1.0.0-10B981?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Vektor010/FiiO-JT1-PEQ-Presets/releases/latest)
[![Telegram](https://img.shields.io/badge/Telegram-NexCore_PC-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/nexcorepc)
[![FiiO](https://img.shields.io/badge/Headphones-FiiO_JT1-black?style=for-the-badge&logo=audio-spectrum)](https://www.fiio.com/)
[![Topping](https://img.shields.io/badge/DAC-Topping_DX1_II-blue?style=for-the-badge)](https://home.toppingaudio.com/)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](#)

*Precision parametric EQ (PEQ) presets measured from lab data to unlock the full potential of the 50 mm FiiO JT1 drivers.*

[⬇️ Download Presets](https://github.com/Vektor010/FiiO-JT1-PEQ-Presets/releases/latest) • [📖 Installation Guide](#-installation-guide) • [⚠️ Troubleshooting](#-why-eq-might-seem-inactive)

</div>

---

## 📌 About

**FiiO / JadeAudio JT1** has no official AutoEq profile out of the box. These presets are derived from lab measurements (*DIY-Audio-Heaven*) to:
- ❌ **Tame mid-bass bloat** (30–150 Hz hump).
- ❌ **Fix boxy 200–250 Hz dip**.
- ✅ **Clarify vocals and micro-detail** cleanly with proper negative **Preamp** to avoid digital clipping.

---

## 🎶 Presets ([`/presets`](./presets/))

| Preset | Best For | Sound Signature |
| :--- | :--- | :--- |
| **[`1_Harman_HiFi`](./presets/FiiO_JT1_1_Harman_HiFi.txt)** | 🌟 **All-Rounder / Music** | Punchy yet clean bass, clear vocals, Harman balance. |
| **[`2_Bass_Club`](./presets/FiiO_JT1_2_Bass_Club.txt)** | 🔊 **Electronic / Hip-Hop** | Elevated sub-bass (<60 Hz) without muddying mids. |
| **[`3_CS2_Gaming`](./presets/FiiO_JT1_3_CS2_Gaming.txt)** | 🎮 **Esports (CS2, Valorant)** | Trimmed explosion boom; boosted footsteps and imaging. |
| **[`Measured_Reference`](./presets/FiiO_JT1_Measured_Reference.txt)** | 🎚 **Mixing & Studio** | Flat compensated reference curve. |

---

## 🚀 Installation Guide

1. Install official **Topping USB Audio Driver** ([toppingaudio.com/download](https://www.toppingaudio.com/download)), reboot, and open `mmsys.cpl` -> Properties -> **Advanced** -> set Windows format to **`24-bit, 96000 Hz`** (or `48000 Hz`).
2. Open [home.toppingaudio.com](https://home.toppingaudio.com/) in Chrome/Edge -> **Connect** -> **PEQ: ON** -> **Import** a `.txt` preset from `/presets` -> **Save to Device** *(also compatible with Equalizer APO / Peace)*.

> [!IMPORTANT]
> **Why EQ Might Seem Inactive:** Setting Windows sample rate to `192000 Hz` or `384000 Hz` causes DAC DSP hardware bypass (`EQ disabled`). Keep `24-bit, 96000 Hz` for full DSP PEQ processing.

---

<div align="center">

### 📣 Telegram Community — **NexCore PC**

[![Telegram](https://img.shields.io/badge/Telegram-NexCore_PC_%7C_@nexcorepc-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/nexcorepc)

Audio gear tuning, DAC drivers, low-latency Windows configs & updates: **[https://t.me/nexcorepc](https://t.me/nexcorepc)**

</div>

---

## 🏷️ Search Tags

`fiio-jt1` `jadeaudio-jt1` `peq-presets` `equalizer-apo` `topping-webhid` `topping-dx1` `gaming-audio` `cs2-sound` `harman-target` `nexcorepc` `vektor010`
