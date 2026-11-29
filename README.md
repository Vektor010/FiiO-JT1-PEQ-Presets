<p align="right">
  <b>🇷🇺 Русский</b> &bull; <a href="README_EN.md"><b>🇺🇸 English</b></a>
</p>

<div align="center">

# 🎧 FiiO / JadeAudio JT1 — Ultimate PEQ Presets

[![Release](https://img.shields.io/badge/Release-v1.0.0-10B981?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Vektor010/FiiO-JT1-PEQ-Presets/releases/latest)
[![Telegram](https://img.shields.io/badge/Telegram-NexCore_PC-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/nexcorepc)
[![FiiO](https://img.shields.io/badge/Headphones-FiiO_JT1-black?style=for-the-badge&logo=audio-spectrum)](https://www.fiio.com/)
[![Topping](https://img.shields.io/badge/DAC-Topping_DX1_II-blue?style=for-the-badge)](https://home.toppingaudio.com/)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](#)

*Точные, научно обоснованные пресеты эквалайзера (Parametric EQ) для раскрытия полного потенциала 50-мм драйверов JT1.*

[⬇️ Скачать пресеты](#-выбор-пресета) • [📖 Инструкция по установке](#-инструкция-по-установке) • [⚠️ Решение проблем](#-важно-почему-эквалайзер-может-не-работать)

</div>

---

## 📌 О проекте

Для наушников **FiiO / JadeAudio JT1** до сих пор нет официального профиля в проекте AutoEq. 
Этот репозиторий решает эту проблему! Пресеты созданы на основе точных лабораторных измерений (от *DIY-Audio-Heaven*), чтобы:
- ❌ **Убрать гул** (горб на мидбасе 30-150 Гц).
- ❌ **Устранить "коробочный" звук** (исправление провала фазоинвертора на 200-250 Гц).
- ✅ **Выделить вокал и детали** (аккуратный подъем верхней середины).

---

## 🎶 Выбор пресета

Все файлы находятся в папке [`/presets`](./presets/). Они заранее настроены с нужным отрицательным **Preamp**, чтобы звук не уходил в клиппинг (искажения).

| 🎛 Пресет | 🎯 Для чего подходит | Описание звучания |
| :--- | :--- | :--- |
| **[`1_Harman_HiFi`](./presets/FiiO_JT1_1_Harman_HiFi.txt)** | 🌟 **Универсальный / Музыка** | Мощный, но собранный и чистый бас. Кристально чистый вокал. Идеальный баланс по стандарту Harman. |
| **[`2_Bass_Club`](./presets/FiiO_JT1_2_Bass_Club.txt)** | 🔊 **Электроника / Хип-Хоп** | Для Basshead'ов. Саб-бас (ниже 60 Гц) приподнят, но очищен от бубнения на средних частотах. |
| **[`3_CS2_Gaming`](./presets/FiiO_JT1_3_CS2_Gaming.txt)** | 🎮 **Киберспорт (CS2, Valorant)** | Срезан гудящий бас (от взрывов), подчеркнуты шаги и позиционирование. Звук "сухой", но максимально информативный. |
| **[`Measured_Reference`](./presets/FiiO_JT1_Measured_Reference.txt)** | 🎚 **Работа со звуком** | Чистая математическая компенсация АЧХ по графику измерений. Максимально ровный, мониторный звук. |

---

## 🚀 Инструкция по установке

<details>
<summary><b>🛠 Шаг 1: Подготовка Windows и драйверов (ОБЯЗАТЕЛЬНО)</b></summary>
<br>

Чтобы Windows корректно отдавала звук на ваш ЦАП (например, Topping DX1 II):
1. Скачайте официальный драйвер **Topping USB Audio Driver** с сайта: [Topping Support](https://www.toppingaudio.com/download)
2. Установите драйвер и перезагрузите ПК.
3. Откройте панель **Звук** в Windows (`Win + R` ➔ введите `mmsys.cpl` ➔ `Enter`).
4. Найдите свой ЦАП (Topping DX1 II) ➔ `Правая кнопка мыши` ➔ `Свойства` ➔ вкладка `Дополнительно`.
5. 🛑 **ВНИМАНИЕ:** Установите формат звука **`24 бит, 96000 Гц`** (или 48000 Гц). 

</details>

<details>
<summary><b>💾 Шаг 2: Загрузка пресетов в ЦАП (Topping WebHID)</b></summary>
<br>

1. Откройте браузер (Chrome / Edge / Brave).
2. Перейдите в панель управления: <kbd>[home.toppingaudio.com](https://home.toppingaudio.com/)</kbd>
3. Нажмите кнопку **Connect** и выберите ваше устройство во всплывающем окне.
4. В левом меню выберите **PEQ** (Parametric Equalizer).
5. Включите главный переключатель: **`PEQ: ON`**.
6. Нажмите **Import** и выберите нужный файл `.txt` из папки `presets`.
7. Выберите профиль (например, Profile 1) и нажмите **Save to Device**, чтобы настройки сохранились в памяти ЦАПа навсегда.

</details>

---

## ⚠️ ВАЖНО: Почему эквалайзер может "не работать" (нет разницы)

Если вы загрузили пресет, но **вообще не слышите разницы**, причина в настройках качества Windows!

> ⛔ **Ошибка:** Если в Windows выбран формат звука `192000 Гц` или `384000 Гц`, встроенный в ЦАП процессор DSP **автоматически отключает эквалайзер (Bypass)**, чтобы не сгореть от нагрузки. Звук идет напрямую, и эквалайзер не применяется.
> 
> ✅ **Решение:** Вернитесь в шаг 1 и поставьте `24 бит, 96000 Гц`. Вы не потеряете в качестве звука, но эквалайзер мгновенно оживет!

---

## ⚙️ Рекомендуемые настройки DAC (Topping)

Если у вас ЦАП от Topping, мы рекомендуем следующие настройки:
*   **PCM Filter:** Выберите `< F-6 Minimum Phase Fast Roll-Off >`. Это дает наиболее естественное звучание транзиентов без эффекта "пред-эха".
*   **Фоновое шипение / Щелчки:** Если при запуске Discord или Telegram вы слышите тихий щелчок, откройте `Topping USB Audio Device Control Panel` (значок "Т" в трее Windows), перейдите во вкладку **Options** и поставьте:
    `Streaming` ➔ **`Always On`**.

---
<div align="center">

### 📣 Telegram-канал — **NexCore PC**

[![Telegram](https://img.shields.io/badge/Telegram-NexCore_PC_%7C_@nexcorepc-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/nexcorepc)

Звук, пресеты ЦАП, настройка ПК и свежие релизы: **[https://t.me/nexcorepc](https://t.me/nexcorepc)**

</div>

---

## 🏷️ Теги для поиска

`fiio-jt1` `jadeaudio-jt1` `peq-presets` `equalizer-apo` `topping-webhid` `topping-dx1` `gaming-audio` `cs2-sound` `harman-target` `nexcorepc` `vektor010`
