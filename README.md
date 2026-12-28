<div align="center">

<img src="assets/hero_banner.png" width="100%" alt="FiiO JT1 PEQ Presets — CS2, Daily & Music Reference"/>

# 🎧 FiiO / JadeAudio JT1 — PEQ Presets, Обучение и База знаний

**Инженерно выверенные профили параметрического эквалайзера (PEQ) для FiiO JT1 + понятный курс для новичков и база знаний для ИИ-агентов**  
*Измерения: `GadgetryTech (KB006x Pinna Clone)` | Математика: `RBJ Biquad` (48 / 96 / 192 кГц) | ЦАП/усилитель: `Topping DX1 II` и `Equalizer APO`*

<br/>

[![Русский](https://img.shields.io/badge/Язык-Русский-A78BFA?style=for-the-badge&labelColor=080D18)](README.md)
[![English](https://img.shields.io/badge/Language-English-42DDF5?style=for-the-badge&labelColor=080D18)](README_EN.md)
[![For Beginners](https://img.shields.io/badge/Для_новичков-Гайд-43D9A3?style=for-the-badge&labelColor=080D18)](docs/BEGINNER_GUIDE.md)
[![Interactive PEQ](https://img.shields.io/badge/Тренажёр-PEQ_Demo-00D4FF?style=for-the-badge&labelColor=080D18)](docs/index.html)
[![AI Knowledge Base](https://img.shields.io/badge/AI_Training-База_знаний-FFA826?style=for-the-badge&labelColor=080D18)](docs/ai-training/AI_AGENT_GUIDE.md)

</div>

---

## 📑 Содержание

1. [Для начинающих: как понять графики и выбрать пресет](#-для-начинающих)
2. [Частотные диапазоны: на что влияет каждая зона](#-частотные-диапазоны)
3. [Обучающие схемы и интерактивный PEQ-тренажёр](#-обучающие-схемы-и-тренажёр)
4. [4 готовых профиля FiiO JT1 и сравнение графиков](#-4-итоговых-профиля-peq)
5. [Отдельно про Preamp и громкость (почему −7.3 dB — это норма)](#-отдельно-про-preamp-и-громкость)
6. [Математическая проверка RBJ Biquad](#-математическая-проверка-rbj-biquad-и-preamp)
7. [Установка на Topping DX1 II и Equalizer APO](#-настройка-topping-dx1-ii-и-equalizer-apo)
8. [База знаний для будущих ИИ-агентов](#-база-знаний-для-будущих-ии-агентов)
9. [Ограничения и честный статус проверок](#-ограничения-и-честный-статус-проверки)

---

## 🌱 Для начинающих

Если вы никогда раньше не настраивали эквалайзер, пройдите этот короткий маршрут — полная версия с примерами лежит в **[Гайде для начинающих](docs/BEGINNER_GUIDE.md)**:

1. **Что такое график АЧХ?** Это «карта громкости» частот наушников от глубокого баса слева (`20 Hz`) до самых звонких высоких справа (`20 kHz`). Серая линия — звук **FiiO JT1** из коробки, зелёный пунктир — ориентир **Harman 2018**, голубая линия — звук после нашего пресета.
2. **Что значат dB на графике?** Это **не** громкость в ваших ушах, а относительный баланс частот (все кривые выровнены к `60 dB @ 500 Hz`).
3. **Какой пресет выбрать?** Универсального «лучшего для всех» нет:
   - Для шутеров (**CS2**) — [`01_CS2_Competitive.txt`](presets/01_CS2_Competitive.txt)
   - Для **Twitch / YouTube / Discord** — [`02_Daily_Twitch_YouTube.txt`](presets/02_Daily_Twitch_YouTube.txt)
   - Для **музыки** — [`03_Music_Reference.txt`](presets/03_Music_Reference.txt)
   - Для **ПК / ноутбука без отдельного ЦАПа (Equalizer APO, 24/7)** — [`04_Universal_NoDAC_LowGain.txt`](presets/04_Universal_NoDAC_LowGain.txt) *(на +3.5 dB громче остальных)*
4. **Как поставить?** Загрузите файл в `Topping Tune` / `home.toppingaudio.com` (если у вас Topping DX1 II) или подключите его в `Equalizer APO` (см. [инструкцию ниже](#-настройка-topping-dx1-ii-и-equalizer-apo)).

### 🗺 Шпаргалка за 60 секунд: как читать графики пресетов

<img src="images/edu/00_How_To_Read_Preset_Chart.png" width="100%" alt="Шпаргалка новичка: как читать графики пресетов на примере 03_Music_Reference"/>

---

## 🎚 Частотные диапазоны

<img src="images/edu/01_How_To_Read_FR_and_Bands.png" width="100%" alt="Как читать график АЧХ и частотные диапазоны"/>

| Диапазон | Частоты (условно) | На что влияет в восприятии |
| :--- | :--- | :--- |
| **Sub-bass** | `20–60 Hz` | Глубина и низкочастотный фундамент |
| **Bass** | `60–250 Hz` | Удар, масса и плотность |
| **Lower Mids** | `250–500 Hz` | Телесность голосов и инструментов |
| **Midrange** | `500–2000 Hz` | Основной диапазон голосов и инструментов |
| **Upper Mids** | `2–4 kHz` | Разборчивость речи и эффект присутствия |
| **Presence** | `4–6 kHz` | Атака, детали и локализация звуков |
| **Treble** | `6–10 kHz` | Яркость, тарелки и шипящие (`с/ш`) |
| **Air** | `10–20 kHz` | Ощущение пространства и верхнего диапазона |

> **Важно:** границы диапазонов условные. Восприятие любого звука зависит от соседних участков, посадки конкретных наушников и самой записи — одна частота не отвечает изолированно только за один конкретный звук.

---

## 🎓 Обучающие схемы и тренажёр

- **Интерактивный PEQ-тренажёр (HTML/JS):** откройте [`docs/index.html`](docs/index.html) (или включите GitHub Pages на папку `/docs`), чтобы вживую крутить **Frequency**, **Gain**, **Q**, переключать **PK / LSC / HSC** и видеть расчёт **Preamp**. *(Это математическая демонстрация работы эквалайзера на RBJ Biquad, а не новое измерение JT1.)*
- **Урок 0 (Шпаргалка):** [Как читать графики пресетов за 60 секунд](images/edu/00_How_To_Read_Preset_Chart.png)
- **Урок 1:** [Как читать АЧХ и частотные диапазоны](images/edu/01_How_To_Read_FR_and_Bands.png)
- **Урок 2:** [Что такое Frequency, Gain и Q Factor](images/edu/02_PEQ_Parameters_Freq_Gain_Q.png)
- **Урок 3:** [Типы фильтров: Peak (PK), Low Shelf (LSC) и High Shelf (HSC)](images/edu/03_Filter_Types_PK_LSC_HSC.png)
- **Урок 4:** [Зачем нужен Preamp и цифровой запас 2 dB](images/edu/04_Preamp_and_Clipping_Audit.png)
- **Урок 5:** [Как исходная АЧХ превращается в скорректированную](images/edu/05_Raw_to_Corrected_Pipeline.png)

<details>
<summary>Развернуть обучающие схемы (Frequency / Gain / Q, типы фильтров и преобразование АЧХ)</summary>

<img src="images/edu/02_PEQ_Parameters_Freq_Gain_Q.png" width="100%" alt="Frequency, Gain и Q Factor"/>
<img src="images/edu/03_Filter_Types_PK_LSC_HSC.png" width="100%" alt="Peak, Low Shelf и High Shelf"/>
<img src="images/edu/05_Raw_to_Corrected_Pipeline.png" width="100%" alt="Превращение исходной АЧХ в скорректированную"/>

</details>

---

## 🎛 4 готовых профиля для FiiO JT1

Все четыре профиля ниже настроены **именно под наушники FiiO / JadeAudio JT1**. Каждый решает свою задачу:
- Профили **`01–03`** — если у вас есть **ЦАП/усилитель** (например, Topping DX1 II) с запасом громкости.
- Профиль **`04`** — если у вас **нет отдельного ЦАПа** (подключение напрямую в материнскую плату, ноутбук или режим Low Gain) и нужен один громкий звук на всё сразу.

<img src="images/04_Profiles_Comparison.png" width="100%" alt="Сравнение основных профилей FiiO JT1"/>

### 1. FiiO JT1 — Игровой профиль для CS2 (`01_CS2_Competitive.txt`)
- **Наушники:** **FiiO / JadeAudio JT1** | **Файл:** [`presets/01_CS2_Competitive.txt`](presets/01_CS2_Competitive.txt)
- **Кому подойдёт:** для соревновательных шутеров (**CS2** и похожих игр), когда важны **громкость, объём сцены («задние» звуки), шаги и контроль взрывов**.
- **Как меняется звук:** убирает гул взрывов, выравнивает середину и детали, добавляет воздух (`10 kHz`) для ширины сцены и слышимости задних звуков, при этом не режет слух. Пространственное позиционирование зависит также от HRTF и игрового аудиомикса.
- **Громкость (`Preamp`):** `-4.0 dB` *(громкий и чёткий даже на Low Gain / без мощного ЦАПа)*

<details>
<summary>📋 Готовый конфиг для Equalizer APO (нажмите, чтобы скопировать)</summary>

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

</details>

| Фильтр | Тип | Частота | Усиление | Q | Понятное назначение |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `LSC` | `85 Hz` | `-3.5 dB` | `0.71` | Уменьшает давление взрывов и гранат |
| 2 | `PK` | `108 Hz` | `-4.0 dB` | `1.05` | Убирает гул и «бочку» баса, чтобы не глушили шаги |
| 3 | `PK` | `215 Hz` | `+3.5 dB` | `1.8` | Восстанавливает плотность и естественность звука |
| 4 | `PK` | `340 Hz` | `+1.5 dB` | `1.7` | Делает голоса тиммейтов и окружение ровнее |
| 5 | `PK` | `2400 Hz` | `-1.6 dB` | `2.2` | Убирает резкость выстрелов и криков |
| 6 | `PK` | `3800 Hz` | `+3.0 dB` | `2.1` | Добавляет чёткости деталям и шагам без визга |
| 7 | `PK` | `4950 Hz` | `+1.4 dB` | `2.4` | Подчёркивает разборчивость без рези в ушах |
| 8 | `PK` | `6150 Hz` | `-2.4 dB` | `3.2` | Сглаживает звон гильз и шипение |
| 9 | `HSC` | `10000 Hz` | `+1.5 dB` | `0.71` | Добавляет воздух, ширину сцены и «задние» планы |

<details>
<summary>📈 Показать график АЧХ — FiiO JT1 (01 CS2 Competitive)</summary>

<img src="images/01_CS2_Competitive.png" width="100%" alt="01 CS2 Competitive"/>

</details>

---

### 2. FiiO JT1 — На каждый день: Twitch / YouTube / Discord (`02_Daily_Twitch_YouTube.txt`)
- **Наушники:** **FiiO / JadeAudio JT1** | **Файл:** [`presets/02_Daily_Twitch_YouTube.txt`](presets/02_Daily_Twitch_YouTube.txt)
- **Кому подойдёт:** если вы много часов смотрите **Twitch, YouTube, фильмы**, сидите в **Discord** и слушаете музыку фоном.
- **Как меняется звук:** сохраняет мягкий глубокий бас (`45 Hz`), убирает «бочку» на мужских голосах, делает речь живой, тёплой и разборчивой, а шипящие (`с/ш`) — мягкими.
- **Громкость (`Preamp`):** `-4.0 dB` *(громкий и комфортный весь день)*

<details>
<summary>📋 Готовый конфиг для Equalizer APO (нажмите, чтобы скопировать)</summary>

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

</details>

| Фильтр | Тип | Частота | Усиление | Q | Понятное назначение |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `LSC` | `45 Hz` | `+2.0 dB` | `0.71` | Добавляет мягкую глубину низам в видео и фильмах |
| 2 | `PK` | `108 Hz` | `-4.0 dB` | `1.05` | Убирает бубнёж и «бочку» в голосах стримеров |
| 3 | `PK` | `215 Hz` | `+3.5 dB` | `1.8` | Возвращает голосам глубину и теплоту |
| 4 | `PK` | `340 Hz` | `+1.5 dB` | `1.7` | Делает речь полной и натуральной |
| 5 | `PK` | `2400 Hz` | `-1.4 dB` | `2.2` | Убирает утомительную резкость при долгом просмотре |
| 6 | `PK` | `3800 Hz` | `+2.8 dB` | `2.1` | Добавляет чёткости речи без крикливости |
| 7 | `PK` | `4950 Hz` | `+1.2 dB` | `2.4` | Выравнивает звучание микрофонов и согласных |
| 8 | `PK` | `6150 Hz` | `-2.6 dB` | `3.2` | Смягчает шипящие согласные (`с/ш`) на стримах |

<details>
<summary>📈 Показать график АЧХ — FiiO JT1 (02 Daily / Twitch / YouTube)</summary>

<img src="images/02_Daily_Twitch_YouTube.png" width="100%" alt="02 Daily Twitch YouTube"/>

</details>

---

### 3. FiiO JT1 — Для музыки: драйвовый объёмный 24/7 (`03_Music_Reference.txt`)
- **Наушники:** **FiiO / JadeAudio JT1** | **Файл:** [`presets/03_Music_Reference.txt`](presets/03_Music_Reference.txt)
- **Кому подойдёт:** для музыки любых жанров — **глубокий мощный бас без бочки, чистый вокал, широкий объём («задние» планы) и отсутствие шипения**. Настроен на основе живого прослушивания и доработки серии `-4.0 dB`.
- **Как меняется звук:** добавляет кач на самом низу (`45 Hz`), убирает гул мидбаса (`108 Hz`), выравнивает середину и детали, гасит шипение (`6.15 kHz`) и открывает воздух сцены (`10 kHz`).
- **Громкость (`Preamp`):** `-4.0 dB` *(громкий и сочный — никакого «одеяла»)*

<details>
<summary>📋 Готовый конфиг для Equalizer APO (нажмите, чтобы скопировать)</summary>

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

</details>

| Фильтр | Тип | Частота | Усиление | Q | Понятное назначение |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `LSC` | `45 Hz` | `+3.5 dB` | `0.71` | Глубокий плотный удар баса (кач) |
| 2 | `PK` | `108 Hz` | `-4.0 dB` | `1.05` | Убирает «бочку» и гул, оставляя удар |
| 3 | `PK` | `215 Hz` | `+3.5 dB` | `1.8` | Возвращает плотность инструментам и голосам |
| 4 | `PK` | `340 Hz` | `+1.5 dB` | `1.7` | Выравнивает звучание гитар, клавиш и вокала |
| 5 | `PK` | `2400 Hz` | `-1.4 dB` | `2.2` | Делает переход к высоким частотам мягче |
| 6 | `PK` | `3800 Hz` | `+2.8 dB` | `2.1` | Возвращает чистоту, ясность и детали без шипения |
| 7 | `PK` | `4950 Hz` | `+1.4 dB` | `2.4` | Убирает «глухоту» в области присутствия |
| 8 | `PK` | `6150 Hz` | `-2.4 dB` | `3.2` | Убирает шипение и резкость тарелок |
| 9 | `HSC` | `10000 Hz` | `+1.5 dB` | `0.71` | Добавляет воздух, ширину сцены и задние планы |

<details>
<summary>📈 Показать график АЧХ — FiiO JT1 (03 Music Reference)</summary>

<img src="images/03_Music_Reference.png" width="100%" alt="03 Music Reference"/>

</details>

---

### 4. FiiO JT1 — Громкий профиль 24/7 без ЦАПа / через Equalizer APO (`04_Universal_NoDAC_LowGain.txt`)
- **Наушники:** **FiiO / JadeAudio JT1** | **Файл:** [`presets/04_Universal_NoDAC_LowGain.txt`](presets/04_Universal_NoDAC_LowGain.txt)
- **Кому подойдёт:** если вам нужен **максимально громкий, живой и объёмный звук без отдельного ЦАПа/усилителя** (подключение напрямую в материнскую плату, ноутбук, Equalizer APO или режим Low Gain) — для музыки, рэпа, игр и фильмов.
- **Как меняется звук:** добавляет глубокий сочный бас (`50 Hz`), слегка подчищает гул (`110 Hz`), возвращает тепло голосу (`215 Hz`), убирает шипение (`6.15 kHz`) и открывает «воздух» (`10 kHz`) для ширины сцены и слышимости задних планов.
- **Громкость (`Preamp`):** `-2.5 dB` *(максимально близко к оригиналу по громкости, с запасом `+0.51 dB`)*

<details>
<summary>📋 Готовый конфиг для Equalizer APO (нажмите, чтобы скопировать)</summary>

```text
Preamp: -2.5 dB
Filter 1: ON LSC Fc 50 Hz Gain 2.0 dB Q 0.71
Filter 2: ON PK Fc 110 Hz Gain -2.2 dB Q 1.0
Filter 3: ON PK Fc 215 Hz Gain 2.0 dB Q 1.6
Filter 4: ON PK Fc 6150 Hz Gain -2.0 dB Q 3.0
Filter 5: ON HSC Fc 10000 Hz Gain 2.0 dB Q 0.71
```

</details>

| Фильтр | Тип | Частота | Усиление | Q | Понятное назначение |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `LSC` | `50 Hz` | `+2.0 dB` | `0.71` | Добавляет глубокий, сочный бас и кач |
| 2 | `PK` | `110 Hz` | `-2.2 dB` | `1.0` | Слегка подчищает гул бочки, сохраняя удар |
| 3 | `PK` | `215 Hz` | `+2.0 dB` | `1.6` | Делает голос теплее и ближе |
| 4 | `PK` | `6150 Hz` | `-2.0 dB` | `3.0` | Убирает шипение и резкость на верхах |
| 5 | `HSC` | `10000 Hz` | `+2.0 dB` | `0.71` | Открывает воздух, ширину сцены и «задние» планы |

<details>
<summary>📈 Показать график АЧХ — FiiO JT1 (04 Universal / No-DAC / Low Gain)</summary>

<img src="images/04_Universal_NoDAC_LowGain.png" width="100%" alt="04 Universal No-DAC Low Gain"/>

</details>

---

### 🎁 Бонус: для наушников FiiO FT1 (`presets/ft1/`)

> ⚠️ **Важно:** этот профиль сделан для другой модели — закрытых наушников **FiiO FT1** (не ставьте его на FiiO JT1!).

- **Наушники:** **FiiO FT1** | **Файл:** [`presets/ft1/FiiO_FT1_Music_Reference.txt`](presets/ft1/FiiO_FT1_Music_Reference.txt)
- **Как меняется звук:** убирает лишний «жир» в басу, делает середину спокойнее и мягко выравнивает высокие частоты без звона и без потери громкости.
- **Громкость (`Preamp`):** `-1.8 dB` *(на `+4.4 dB` громче старой версии `-6.2 dB`, с запасом от перегруза)*

<details>
<summary>📋 Готовый конфиг FiiO FT1 для Equalizer APO (нажмите, чтобы скопировать)</summary>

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

| № | Тип | Частота | Усиление | Q | Понятное назначение |
| :-: | :-: | :-: | :-: | :-: | :--- |
| 1 | `LSC` | `175 Hz` | `-3.5 dB` | `0.71` | Плавно убирает избыточный бас и лишнюю теплоту |
| 2 | `PK` | `1150 Hz` | `-1.5 dB` | `1.6` | Слегка успокаивает середину |
| 3 | `PK` | `1850 Hz` | `-3.2 dB` | `1.8` | Сглаживает навязчивый акцент на вокале |
| 4 | `PK` | `3800 Hz` | `+1.4 dB` | `2.0` | Мягко возвращает чёткость и детали |
| 5 | `PK` | `6150 Hz` | `+1.2 dB` | `2.4` | Слегка приподнимает зону присутствия |
| 6 | `PK` | `7800 Hz` | `-2.5 dB` | `2.8` | Убирает лишнюю яркость и звон |

<details>
<summary>📈 Показать график АЧХ — FiiO FT1 (Music Reference)</summary>

<img src="images/FiiO_FT1_Music_Reference.png" width="100%" alt="FiiO FT1 Music Reference Bonus Profile"/>

</details>

---

## 🛡 Отдельно про Preamp и громкость

<img src="images/edu/04_Preamp_and_Clipping_Audit.png" width="100%" alt="Preamp и цифровой запас 2 dB"/>

- **Почему положительные фильтры вызывают клиппинг?** Если поднять частоты (например, суммарно до `+5.25 dB` на `4 kHz`), громкие сигналы выйдут за цифровой потолок `0 dBFS` — появятся треск и хрип.
- **Чем отличается Gain фильтра от Preamp?** `Gain` меняет громкость **конкретного участка** частот (меняет баланс), а `Preamp` сдвигает **весь** сигнал целиком вниз до фильтров, чтобы не было перегруза.
- **Пример (`-6.5` vs `-5.5 dB`):** если при неизменных фильтрах поменять `Preamp` с `-6.5 dB` на `-5.5 dB`, общая громкость вырастет примерно на `1 dB`, но сам тональный баланс **никак не изменится**, а цифровой запас от клиппинга сократится.
- **Громче ≠ качественнее:** `dB` на нормализованной АЧХ показывают баланс частот, а не реальный SPL на ваших ушах. Если после включения EQ стало тише — поднимите громкость на усилителе (**Topping DX1 II**), проверьте громкость Windows/плеера или переключите `Low Gain` → `High Gain`, не трогая фильтры.

---

## 🧮 Математическая проверка RBJ Biquad и Preamp

Скрипт проверки: [`verify_peq.py`](verify_peq.py). Генератор графиков: [`scripts/generate_charts.ps1`](scripts/generate_charts.ps1).  
Постоянные правила проекта зафиксированы в [`PEQ_METHODOLOGY.md`](PEQ_METHODOLOGY.md) и [`PRESET_CHANGE_POLICY.md`](PRESET_CHANGE_POLICY.md):

| Профиль | Preamp | MaxBoost (`48 / 96 / 192 kHz`) | Запас @ 48k | Запас @ 96k | Запас @ 192k |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `01_CS2_Competitive` | `-4.0 dB` | `+3.066 / +3.072 / +3.074 dB` | **`+0.934 dB`** | **`+0.928 dB`** | **`+0.926 dB`** |
| `02_Daily_Twitch_YouTube` | `-4.0 dB` | `+2.839 / +2.839 / +2.839 dB` | **`+1.161 dB`** | **`+1.161 dB`** | **`+1.161 dB`** |
| `03_Music_Reference` | `-4.0 dB` | `+3.249 / +3.249 / +3.249 dB` | **`+0.751 dB`** | **`+0.751 dB`** | **`+0.751 dB`** |

---

## 🔌 Настройка Topping DX1 II и Equalizer APO

1. **Topping DX1 II (`EQ1–EQ3`):** откройте `home.toppingaudio.com` или `Topping Tune` и перенесите фильтры и `Preamp` из нужного `.txt` файла. Аппаратный PEQ работает до **`192 kHz`** включительно (рекомендуется Windows `24-bit / 48000 Hz`). При нехватке громкости в `Low Gain` проверьте уровень в Windows/плеере, выход (`3.5 mm` / `4.4 mm`) и при необходимости переключите `High Gain`.
2. **Equalizer APO:** скачайте нужный `.txt` из `presets/` и подключите его через `Include:` в `C:\Program Files\EqualizerAPO\config\config.txt` (не включайте одновременно APO и аппаратный PEQ в DX1 II).

---

## 🤖 База знаний для будущих ИИ-агентов

В папке [`docs/ai-training/`](docs/ai-training/AI_AGENT_GUIDE.md) собрана полная документация (17-шаговый алгоритм, валидация замеров, целевые кривые, математика RBJ Biquad, расчёт Preamp, стандарты графиков и готовый промт для любых других наушников без привязки к JT1):

- **Точка входа для ИИ:** [`docs/ai-training/AI_AGENT_GUIDE.md`](docs/ai-training/AI_AGENT_GUIDE.md)
- **Универсальный промт для новых наушников:** [`docs/ai-training/PROMPT_TEMPLATE_NEW_HEADPHONES.md`](docs/ai-training/PROMPT_TEMPLATE_NEW_HEADPHONES.md)

---

## ⚠️ Ограничения и честный статус проверки

- Все кривые и фильтры рассчитаны математически на основе усреднённого замера `GadgetryTech (KB006x Pinna Clone)` и исходных прогонов `L4/L5/L7` и `R1/R2/R3`.
- **Реальное прослушивание и аппаратный тест на связке FiiO JT1 + Topping DX1 II:** `[NOT RUN]`. Финальную оценку комфорта и громкости рекомендуется проверить на собственных ушах (например, в слепом A/B тесте).

---

<div align="center">

[![Telegram](https://img.shields.io/badge/Telegram-%40nexcorepc-080D18?style=for-the-badge&logo=telegram&logoColor=42DDF5)](https://t.me/nexcorepc/)
[![YouTube](https://img.shields.io/badge/YouTube-%40Skylake159-080D18?style=for-the-badge&logo=youtube&logoColor=FF2E93)](https://www.youtube.com/@Skylake159/videos)
[![Steam](https://img.shields.io/badge/Steam-159rus-080D18?style=for-the-badge&logo=steam&logoColor=A78BFA)](https://steamcommunity.com/id/159rus/)
[![GitHub](https://img.shields.io/badge/GitHub-Vektor010-080D18?style=for-the-badge&logo=github&logoColor=42DDF5)](https://github.com/Vektor010)

**⭐ Если пресеты оказались полезны — поставь [Star](https://github.com/Vektor010/FiiO-JT1-PEQ-Presets/stargazers) и заходи в [Telegram](https://t.me/nexcorepc/)!**

</div>
