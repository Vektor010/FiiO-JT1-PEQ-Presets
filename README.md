<p align="right">
  <b>🇷🇺 Русский</b> &bull; <a href="README_EN.md"><b>🇺🇸 English</b></a>
</p>

<div align="center">

# 🎧 FiiO / JadeAudio JT1 — PEQ Presets (v2.0)

[![Release](https://img.shields.io/badge/Release-v2.0.0-10B981?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Vektor010/FiiO-JT1-PEQ-Presets/releases/latest)
[![Telegram](https://img.shields.io/badge/Telegram-NexCore_PC-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/nexcorepc)
[![FiiO](https://img.shields.io/badge/Headphones-FiiO_JT1-black?style=for-the-badge)](https://www.fiio.com/)
[![Topping](https://img.shields.io/badge/DAC-Topping_DX1_II-blue?style=for-the-badge)](https://home.toppingaudio.com/)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](#)

*Обновлённые пресеты параметрического эквалайзера (PEQ) для 3 слотов памяти **Topping DX1 II** и **Equalizer APO**, построенные по реальным замерам **FiiO x JadeAudio JT1** на стенде `GadgetryTech (KB006x)`.*

[⬇️ Пресеты и графики](#-3-пресета-под-3-сейва) • [📊 Что исправлено в JT1](#-что-показали-замеры-fiio-jt1) • [📖 Установка (Topping / APO)](#-инструкция-по-установке) • [⚠️ Почему EQ может не работать](#️-важно-почему-эквалайзер-может-не-работать)

</div>

---

## 📊 Что показали замеры FiiO JT1 (и почему старые пресеты удалены)

Старые пресеты в репозитории были удалены, так как они почти не исправляли реальные провалы АЧХ. По усреднённому замеру **FiiO x JadeAudio JT1 (AVG)** на [gadgetrytech.squig.link](https://gadgetrytech.squig.link/headsets/?share=Harman_2018_Target,FiiO_JT1) против эталона **Harman 2018 Target** у стоковых наушников есть 4 чёткие проблемы:

1. **Горб на мидбасе (`80–130 Гц`, +6…+7 дБ выше Harman)** — даёт гул и эффект «бочки», который маскирует голоса и шаги в играх.
2. **Глубокая яма на нижней середине (`200–250 Гц`, около -6 дБ)** — голоса и инструменты звучат «тонко» и отдалённо.
3. **Узкий провал на `670–690 Гц`** — дополнительная просадка в теле вокала.
4. **Провал в зоне присутствия (`3,5–4,5 кГц`)** — именно в этом диапазоне находятся **шаги, перезарядки в CS2** и разборчивость речи.

> **Важно про диапазон выше 8,4 кГц:** на графиках узкие провалы в районе `9,3 кГц` и `14 кГц` не трогаются эквалайзером намеренно — это индивидуальные резонансы стенда/ушного канала, и их подъём в плюс на реальных ушах даёт только резкий звон.

---

## 🎶 3 пресета под 3 сейва

Все файлы лежат в папке [`/presets`](./presets/) и содержат не более 10 полос (полностью совместимы с памятью **Topping DX1 II** / **Topping Tune** и **Equalizer APO**).

> На графиках ниже: **зелёная линия** — сток FiiO JT1, **серый пунктир** — эталон Harman 2018, **красная линия** — итоговый звук с пресетом.

---

### 1. [`1_FiiO_JT1_Twitch_Harman.txt`](./presets/1_FiiO_JT1_Twitch_Harman.txt) — Твич / YouTube / Универсальный
Выравнивает FiiO JT1 максимально близко к эталону **Harman 2018** от `20 Гц` до `6 кГц`: убирает гул на `120 Гц`, вытаскивает провалы на `220 Гц` и `690 Гц`, поднимает разборчивость на `3,8 кГц`. Голоса звучат чисто, естественно и без усталости.

![График пресета 1 - Твич и Harman 2018](./images/1_twitch_harman.png)

---

### 2. [`2_FiiO_JT1_Bass_Music.txt`](./presets/2_FiiO_JT1_Bass_Music.txt) — Басс / Музыка
Сохраняет ровную середину и чистый вокал (без провалов на `220` и `690 Гц`), но добавляет широкую низкочастотную полку **`LSC 85 Hz +4.5 dB`** с подчисткой гула на `125 Гц` (`-5.0 dB`). Глубокий качающий саббас без наезда на вокал и гитары.

![График пресета 2 - Басс и Музыка](./images/2_bass_music.png)

---

### 3. [`3_FiiO_JT1_CS2_Steps.txt`](./presets/3_FiiO_JT1_CS2_Steps.txt) — CS2 / Шутеры (шаги)
Убирает лишний низ ниже `140 Гц` (`LSC 110 Hz -7.0 dB` + `PK 130 Hz -4.0 dB`), чтобы взрывы гранат и выстрелы не глушили тихие звуки, выравнивает речь тиммейтов (`220` / `690 Гц`), усиливает зону шагов на `3,8 кГц` (`+8.5 dB`) и слегка смягчает резкость на `5,8 кГц` (`-2.5 dB`).

![График пресета 3 - CS2 Шаги](./images/3_cs2_steps.png)

---

## 🚀 Инструкция по установке

### Вариант А: В память ЦАПа Topping DX1 II (3 сейва, работает без программ в Windows)
1. Установите драйвер **Topping USB Audio Driver** с [официального сайта Topping](https://www.toppingaudio.com/download) и перезагрузите ПК.
2. В Windows (`Win + R` ➔ `mmsys.cpl`) откройте свойства **Topping DX1 II** ➔ вкладка `Дополнительно` ➔ поставьте **`24 бит, 96000 Гц`** (или `48000 Гц`).
3. Откройте в Chrome/Edge панель **[home.toppingaudio.com](https://home.toppingaudio.com/)** (или десктопную **Topping Tune**), нажмите **Connect** и выберите ваш ЦАП.
4. Перейдите в **PEQ**, включите **`PEQ: ON`**, импортируйте по очереди 3 файла из [`/presets`](./presets/) в слоты 1, 2 и 3 и сохраните (**Save to Device**).

### Вариант Б: Через Equalizer APO (для любого источника)
1. Скачайте **Equalizer APO** с [SourceForge](https://sourceforge.net/projects/equalizerapo/).
2. При установке в окне **Configurator** отметьте ваше устройство вывода и перезагрузите ПК.
3. Откройте `C:\Program Files\EqualizerAPO\config\config.txt`, вставьте содержимое нужного `.txt` файла из [`/presets`](./presets/) и сохраните (`Ctrl + S`).

---

## ⚠️ ВАЖНО: Почему эквалайзер в Topping может «не работать»

> ⛔ **Проблема:** Если в настройках звука Windows выбрано `192000 Гц` или `384000 Гц`, встроенный DSP-процессор ЦАПа **автоматически отключает эквалайзер (Bypass)**, и звук идёт без изменений.
>
> ✅ **Решение:** Поставьте в Windows **`24 бит, 96000 Гц`** (или `48000 Гц`) — эквалайзер сразу начнёт работать.

### Рекомендуемые настройки драйвера Topping:
* **PCM Filter:** `< F-6 Minimum Phase Fast Roll-Off >` — наиболее естественная передача атак без пред-эха.
* **Щелчки при запуске Discord / браузера:** в `Topping USB Audio Device Control Panel` (вкладка `Options`) выберите `Streaming` ➔ **`Always On`**.

---

<div align="center">

### 📣 Telegram-канал — **NexCore PC**

[![Telegram](https://img.shields.io/badge/Telegram-NexCore_PC_%7C_@nexcorepc-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/nexcorepc)

Звук, пресеты ЦАП, настройка ПК и свежие релизы: **[https://t.me/nexcorepc](https://t.me/nexcorepc)**

</div>
