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
- **Кому подойдёт:** для соревновательных шутеров (**CS2** и похожих игр), когда важно хорошо слышать шаги, перезарядку и не глохнуть от взрывов.
- **Как меняется звук:** Настройка оптимизирована для соревновательной игры: снижен избыток баса, уменьшена маскировка тихих звуков низкими частотами, скорректированы нижняя середина и область присутствия. Цель — улучшить разборчивость игровых звуков и сохранить комфортное восприятие выстрелов. Пространственное позиционирование зависит также от HRTF и игрового аудиомикса.
- **Громкость (`Preamp`):** `-7.5 dB` *(нужен запас громкости на усилителе или громкость Windows/ЦАПа повыше)*

<details>
<summary>📋 Готовый конфиг для Equalizer APO (нажмите, чтобы скопировать)</summary>

```text
Preamp: -7.5 dB
Filter 1: ON LSC Fc 90 Hz Gain -4.5 dB Q 0.71
Filter 2: ON PK Fc 110 Hz Gain -4.2 dB Q 1.15
Filter 3: ON PK Fc 215 Hz Gain 5.0 dB Q 1.8
Filter 4: ON PK Fc 340 Hz Gain 2.4 dB Q 1.7
Filter 5: ON PK Fc 2400 Hz Gain -1.8 dB Q 2.2
Filter 6: ON PK Fc 3800 Hz Gain 4.8 dB Q 2.1
Filter 7: ON PK Fc 4950 Hz Gain 2.6 dB Q 2.4
Filter 8: ON PK Fc 6150 Hz Gain -1.8 dB Q 3.5
```

</details>

| Фильтр | Тип | Частота | Усиление | Q | Понятное назначение |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `LSC` | `90 Hz` | `-4.5 dB` | `0.71` | Уменьшает давление взрывов и гранат |
| 2 | `PK` | `110 Hz` | `-4.2 dB` | `1.15` | Убирает гулкость баса, чтобы не заглушать тихие звуки |
| 3 | `PK` | `215 Hz` | `+5.0 dB` | `1.8` | Возвращает плотность и естественность звука |
| 4 | `PK` | `340 Hz` | `+2.4 dB` | `1.7` | Делает голоса тиммейтов и окружение ровнее |
| 5 | `PK` | `2400 Hz` | `-1.8 dB` | `2.2` | Убирает резкость выстрелов и криков |
| 6 | `PK` | `3800 Hz` | `+4.8 dB` | `2.1` | Добавляет чёткости мелким деталям и шагам |
| 7 | `PK` | `4950 Hz` | `+2.6 dB` | `2.4` | Подчёркивает разборчивость без рези в ушах |
| 8 | `PK` | `6150 Hz` | `-1.8 dB` | `3.5` | Сглаживает звон гильз и резкие высокие частоты |

<details>
<summary>📈 Показать график АЧХ — FiiO JT1 (01 CS2 Competitive)</summary>

<img src="images/01_CS2_Competitive.png" width="100%" alt="01 CS2 Competitive"/>

</details>

---

### 2. FiiO JT1 — На каждый день: Twitch / YouTube / Discord (`02_Daily_Twitch_YouTube.txt`)
- **Наушники:** **FiiO / JadeAudio JT1** | **Файл:** [`presets/02_Daily_Twitch_YouTube.txt`](presets/02_Daily_Twitch_YouTube.txt)
- **Кому подойдёт:** если вы много часов смотрите **Twitch, YouTube, фильмы**, сидите в **Discord** и слушаете музыку фоном.
- **Как меняется звук:** убирает бубнёж на мужских голосах, делает речь живой, тёплой и разборчивой, а резкие шипящие звуки (`с/ш`) — мягкими, чтобы уши не уставали весь день.
- **Громкость (`Preamp`):** `-7.1 dB` *(рассчитан на ЦАП/усилитель с запасом громкости)*

<details>
<summary>📋 Готовый конфиг для Equalizer APO (нажмите, чтобы скопировать)</summary>

```text
Preamp: -7.1 dB
Filter 1: ON PK Fc 108 Hz Gain -6.0 dB Q 1.05
Filter 2: ON PK Fc 215 Hz Gain 5.5 dB Q 1.8
Filter 3: ON PK Fc 340 Hz Gain 2.5 dB Q 1.7
Filter 4: ON PK Fc 2400 Hz Gain -2.0 dB Q 2.2
Filter 5: ON PK Fc 3800 Hz Gain 4.6 dB Q 2.1
Filter 6: ON PK Fc 4950 Hz Gain 2.4 dB Q 2.4
Filter 7: ON PK Fc 6150 Hz Gain -2.0 dB Q 3.5
```

</details>

| Фильтр | Тип | Частота | Усиление | Q | Понятное назначение |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `PK` | `108 Hz` | `-6.0 dB` | `1.05` | Убирает бубнёж и «бочку» в голосах стримеров |
| 2 | `PK` | `215 Hz` | `+5.5 dB` | `1.8` | Возвращает голосам глубину и теплоту |
| 3 | `PK` | `340 Hz` | `+2.5 dB` | `1.7` | Делает речь полной и натуральной |
| 4 | `PK` | `2400 Hz` | `-2.0 dB` | `2.2` | Убирает утомительную резкость при долгом просмотре |
| 5 | `PK` | `3800 Hz` | `+4.6 dB` | `2.1` | Добавляет чёткости речи без крикливости |
| 6 | `PK` | `4950 Hz` | `+2.4 dB` | `2.4` | Выравнивает звучание микрофонов и согласных |
| 7 | `PK` | `6150 Hz` | `-2.0 dB` | `3.5` | Смягчает шипящие согласные (`с/ш`) на стримах |

<details>
<summary>📈 Показать график АЧХ — FiiO JT1 (02 Daily / Twitch / YouTube)</summary>

<img src="images/02_Daily_Twitch_YouTube.png" width="100%" alt="02 Daily Twitch YouTube"/>

</details>

---

### 3. FiiO JT1 — Для музыки по эталону Harman 2018 (`03_Music_Reference.txt`)
- **Наушники:** **FiiO / JadeAudio JT1** | **Файл:** [`presets/03_Music_Reference.txt`](presets/03_Music_Reference.txt)
- **Кому подойдёт:** для вдумчивого прослушивания музыки любых жанров, если у вас есть ЦАП/усилитель и хочется максимально ровного, сбалансированного звука без перекосов.
- **Как меняется звук:** убирает лишний гул баса, возвращает «тело» инструментам и вокалу, открывает детали и оставляет тарелки мягкими и комфортными.
- **Громкость (`Preamp`):** `-8.0 dB` *(для полного раскрытия нужен ЦАП/усилитель)*

<details>
<summary>📋 Готовый конфиг для Equalizer APO (нажмите, чтобы скопировать)</summary>

```text
Preamp: -8.0 dB
Filter 1: ON PK Fc 40 Hz Gain -1.2 dB Q 1.4
Filter 2: ON PK Fc 108 Hz Gain -6.4 dB Q 1.05
Filter 3: ON PK Fc 215 Hz Gain 6.0 dB Q 1.8
Filter 4: ON PK Fc 340 Hz Gain 2.8 dB Q 1.7
Filter 5: ON PK Fc 2400 Hz Gain -1.6 dB Q 2.2
Filter 6: ON PK Fc 3800 Hz Gain 5.0 dB Q 2.1
Filter 7: ON PK Fc 4950 Hz Gain 3.2 dB Q 2.4
Filter 8: ON PK Fc 6150 Hz Gain -1.8 dB Q 3.5
```

</details>

| Фильтр | Тип | Частота | Усиление | Q | Понятное назначение |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `PK` | `40 Hz` | `-1.2 dB` | `1.4` | Делает глубокий бас более собранным |
| 2 | `PK` | `108 Hz` | `-6.4 dB` | `1.05` | Убирает гулкость баса, очищая середину и вокал |
| 3 | `PK` | `215 Hz` | `+6.0 dB` | `1.8` | Возвращает плотность инструментам и голосам |
| 4 | `PK` | `340 Hz` | `+2.8 dB` | `1.7` | Выравнивает звучание гитар, клавиш и вокала |
| 5 | `PK` | `2400 Hz` | `-1.6 dB` | `2.2` | Делает переход к высоким частотам мягче |
| 6 | `PK` | `3800 Hz` | `+5.0 dB` | `2.1` | Возвращает чистоту, ясность и детали записи |
| 7 | `PK` | `4950 Hz` | `+3.2 dB` | `2.4` | Убирает «глухоту» в области присутствия |
| 8 | `PK` | `6150 Hz` | `-1.8 dB` | `3.5` | Убирает лишнюю яркость, чтобы не резали тарелки |

<details>
<summary>📈 Показать график АЧХ — FiiO JT1 (03 Music Reference)</summary>

<img src="images/03_Music_Reference.png" width="100%" alt="03 Music Reference"/>

</details>

---

### 4. FiiO JT1 — Громкий профиль 24/7 без ЦАПа / через Equalizer APO (`04_Universal_NoDAC_LowGain.txt`)
- **Наушники:** **FiiO / JadeAudio JT1** | **Файл:** [`presets/04_Universal_NoDAC_LowGain.txt`](presets/04_Universal_NoDAC_LowGain.txt)
- **Кому подойдёт:** если у вас **нет отдельного мощного ЦАПа** (наушники включены прямо в материнскую плату, ноутбук, телефонный переходник) или вы пользуетесь **Equalizer APO / режимом Low Gain**, где обычные пресеты играют слишком тихо. Лучший единый вариант **на каждый день (24/7)**: для музыки, Twitch, YouTube и обычных игр.
- **Как меняется звук:** звучит заметно громче других профилей, даёт глубокий плотный удар баса (на самом низу), но полностью убирает «бочку» и гул, чтобы голоса и детали оставались кристально чистыми. Уши не устают даже после целого дня за ПК.
- **Громкость (`Preamp`):** `-4.5 dB` *(на `+3.5 dB` громче музыкального профиля `03`, но всё ещё без хрипов и перегруза)*

<details>
<summary>📋 Готовый конфиг для Equalizer APO (нажмите, чтобы скопировать)</summary>

```text
Preamp: -4.5 dB
Filter 1: ON LSC Fc 45 Hz Gain 3.8 dB Q 0.71
Filter 2: ON PK Fc 108 Hz Gain -6.4 dB Q 1.05
Filter 3: ON PK Fc 215 Hz Gain 3.8 dB Q 1.8
Filter 4: ON PK Fc 340 Hz Gain 1.6 dB Q 1.7
Filter 5: ON PK Fc 2400 Hz Gain -1.4 dB Q 2.2
Filter 6: ON PK Fc 3800 Hz Gain 3.5 dB Q 2.1
Filter 7: ON PK Fc 4950 Hz Gain 2.0 dB Q 2.4
Filter 8: ON PK Fc 6150 Hz Gain -1.6 dB Q 3.5
```

</details>

| Фильтр | Тип | Частота | Усиление | Q | Понятное назначение |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `LSC` | `45 Hz` | `+3.8 dB` | `0.71` | Добавляет глубокий плотный удар на самом низу без гула |
| 2 | `PK` | `108 Hz` | `-6.4 dB` | `1.05` | Полностью убирает «бочку» и гул баса, чтобы не мазал голос |
| 3 | `PK` | `215 Hz` | `+3.8 dB` | `1.8` | Возвращает плотность и теплоту звучания |
| 4 | `PK` | `340 Hz` | `+1.6 dB` | `1.7` | Делает голоса и музыку естественнее |
| 5 | `PK` | `2400 Hz` | `-1.4 dB` | `2.2` | Убирает лишнюю резкость на громких моментах |
| 6 | `PK` | `3800 Hz` | `+3.5 dB` | `2.1` | Добавляет чёткости голосам, деталям и шагам |
| 7 | `PK` | `4950 Hz` | `+2.0 dB` | `2.4` | Делает звук более открытым и разборчивым |
| 8 | `PK` | `6150 Hz` | `-1.6 dB` | `3.5` | Убирает режущие высокие частоты для комфорта 24/7 |

<details>
<summary>📈 Показать график АЧХ — FiiO JT1 (04 Universal / No-DAC / Low Gain)</summary>

<img src="images/04_Universal_NoDAC_LowGain.png" width="100%" alt="04 Universal No-DAC Low Gain"/>

</details>

---

### 🎁 Бонус: для наушников FiiO FT1 (`presets/ft1/`)

> ⚠️ **Важно:** этот профиль сделан для другой модели — закрытых наушников **FiiO FT1** (не ставьте его на FiiO JT1!).

- **Наушники:** **FiiO FT1** | **Файл:** [`presets/ft1/FiiO_FT1_Music_Reference.txt`](presets/ft1/FiiO_FT1_Music_Reference.txt)
- **Как меняется звук:** убирает лишний «жир» в басу, делает середину спокойнее и выравнивает провалы на высоких частотах без резкости и звона.
- **Громкость (`Preamp`):** `-6.2 dB`

<details>
<summary>📋 Готовый конфиг FiiO FT1 для Equalizer APO (нажмите, чтобы скопировать)</summary>

```text
Preamp: -6.2 dB
Filter 1: ON LSC Fc 175 Hz Gain -3.8 dB Q 0.71
Filter 2: ON PK Fc 1150 Hz Gain -1.2 dB Q 1.6
Filter 3: ON PK Fc 1850 Hz Gain -3.2 dB Q 1.8
Filter 4: ON PK Fc 3800 Hz Gain 4.6 dB Q 2.3
Filter 5: ON PK Fc 5150 Hz Gain -3.4 dB Q 4.0
Filter 6: ON PK Fc 6150 Hz Gain 4.4 dB Q 2.8
Filter 7: ON PK Fc 7800 Hz Gain -2.4 dB Q 2.8
```

</details>

| № | Тип | Частота | Усиление | Q | Понятное назначение |
| :-: | :-: | :-: | :-: | :-: | :--- |
| 1 | `LSC` | `175 Hz` | `-3.8 dB` | `0.71` | Плавно убирает избыточный бас и лишнюю теплоту |
| 2 | `PK` | `1150 Hz` | `-1.2 dB` | `1.6` | Слегка успокаивает середину |
| 3 | `PK` | `1850 Hz` | `-3.2 dB` | `1.8` | Сглаживает навязчивый акцент на вокале |
| 4 | `PK` | `3800 Hz` | `+4.6 dB` | `2.3` | Возвращает чёткость и детали |
| 5 | `PK` | `5150 Hz` | `-3.4 dB` | `4.0` | Выравнивает стык между соседними фильтрами |
| 6 | `PK` | `6150 Hz` | `+4.4 dB` | `2.8` | Вытягивает провал в зоне присутствия |
| 7 | `PK` | `7800 Hz` | `-2.4 dB` | `2.8` | Убирает лишнюю яркость и звон |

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

| Профиль | Preamp (производный) | MaxBoost (`48 / 96 / 192 kHz`) | Запас @ 48k | Запас @ 96k | Запас @ 192k |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `01_CS2_Competitive` | `-7.5 dB` | `+5.368 / +5.403 / +5.411 dB` | **`+2.132 dB`** | **`+2.097 dB`** | **`+2.089 dB`** |
| `02_Daily_Twitch_YouTube` | `-7.1 dB` | `+5.041 / +5.069 / +5.075 dB` | **`+2.059 dB`** | **`+2.031 dB`** | **`+2.025 dB`** |
| `03_Music_Reference` | `-8.0 dB` | `+5.846 / +5.898 / +5.911 dB` | **`+2.154 dB`** | **`+2.102 dB`** | **`+2.089 dB`** |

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
