# GRAPH_AND_PRESET_AUDIT — Полный аудит графиков, изображений и PEQ-пресетов

Дата аудита: `2026-12-28`  
Репозиторий: `https://github.com/Vektor010/FiiO-JT1-PEQ-Presets` (локально `repo_jt1`)

---

## 1. Проверка первоисточников измерений
- **Источник:** `https://gadgetrytech.squig.link/headsets/` (раздел **Headsets**, не IEM, не FiiO FT1).
- **Модель:** `FiiO x JadeAudio JT1` (`KB006x Pinna Clone`, `REW V5.30 beta 1`, `Nov 22, 2023`, сглаживание `1/24 oct`).
- **Файлы в `measurements/`:**
  - `FiiO_JT1_L.txt` (`481` точка, `20–20000 Hz`, SHA256 совпадает с первоисточником `True`)
  - `FiiO_JT1_R.txt` (`481` точка, `20–20000 Hz`, SHA256 совпадает с первоисточником `True`)
  - `Harman_2018_Target.txt` (`957` точек, `19.999–20000 Hz`, SHA256 совпадает с первоисточником `True`)
- **Нормализация:** `60.0 dB @ 500 Hz` (сырой `500 Hz`: `L = 81.854 dB`, `R = 82.201 dB`, `Harman = 89.248 dB`).

---

## 2. Математическая проверка RBJ Biquad и попиксельная сверка PNG

| Профиль | Файл | Preamp | MaxBoost @ 48 / 96 / 192 kHz | Запас @ 48 / 96 / 192 kHz | Попиксельная ошибка `With EQ` на PNG (14 точек) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **CS2 Competitive** | `presets/01_CS2_Competitive.txt` (6 полос) | `-7.0 dB` | `+4.906` / `+4.887` / `+4.883 dB` | `+2.094` / `+2.113` / `+2.117 dB` | `MaxErr = 0.096 dB`, `AvgErr = 0.029 dB` (**OK**) |
| **Daily / Twitch / YT** | `presets/02_Daily_Twitch_YouTube.txt` (5 полос) | `-6.5 dB` | `+4.441` / `+4.419` / `+4.414 dB` | `+2.059` / `+2.081` / `+2.086 dB` | `MaxErr = 0.092 dB`, `AvgErr = 0.028 dB` (**OK**) |
| **Music Reference** | `presets/03_Music_Reference.txt` (6 полос) | `-7.3 dB` | `+5.250` / `+5.234` / `+5.230 dB` | `+2.050` / `+2.066` / `+2.070 dB` | `MaxErr = 0.077 dB`, `AvgErr = 0.030 dB` (**OK**) |

---

## 3. Реестр всех графических файлов репозитория

| Файл изображения | Профиль | Источник данных | Соответствие PEQ | Результат |
| :--- | :--- | :--- | :--- | :--- |
| `images/01_CS2_Competitive.png` | CS2 Competitive | `measurements/FiiO_JT1_L.txt`, `R.txt`, `Harman_2018_Target.txt` | Кривая `With EQ` на 100% совпадает с `presets/01_CS2_Competitive.txt` (`MaxErr 0.096 dB`); выносками подписаны 3 из 6 полос | **PASS (требует выносок для всех 6 полос)** |
| `images/02_Daily_Twitch_YouTube.png` | Daily / Twitch / YouTube | `measurements/FiiO_JT1_L.txt`, `R.txt`, `Harman_2018_Target.txt` | Кривая `With EQ` на 100% совпадает с `presets/02_Daily_Twitch_YouTube.txt` (`MaxErr 0.092 dB`); выносками подписаны 3 из 5 полос | **PASS (требует выносок для всех 5 полос)** |
| `images/03_Music_Reference.png` | Music Reference | `measurements/FiiO_JT1_L.txt`, `R.txt`, `Harman_2018_Target.txt` | Кривая `With EQ` на 100% совпадает с `presets/03_Music_Reference.txt` (`MaxErr 0.077 dB`); выносками подписаны 3 из 6 полос | **PASS (требует выносок для всех 6 полос)** |
| `images/04_Profiles_Comparison.png` | Все 3 профиля | `measurements/*` + `presets/01–03` | Построено `scripts/generate_charts.ps1`; попиксельная сверка: `[NOT VERIFIED]` | **`[NOT VERIFIED]` (визуально OK)** |
| `images/04_Comparison_KB006x_REW_Harman.png` | Сравнение L/R и Harman | `measurements/*` | Относится к прошлому аудиту L/R, не привязано к PEQ; не используется в `README.md` | **OUTDATED / UNUSED** |
| `images/edu/04_Preamp_and_Clipping_Audit.png` | Preamp (на базе Music) | `presets/03_Music_Reference.txt` | Построено `scripts/generate_charts.ps1` (`-7.3 dB`, запас `+2.05 dB`) | **PASS** |
| `images/edu/01_How_To_Read_FR_and_Bands.png` | Обучающая (Stock) | `measurements/*` | Построено `scripts/generate_charts.ps1` | **PASS** |
| `images/edu/02_PEQ_Parameters_Freq_Gain_Q.png` | Обучающая (RBJ Demo) | Уравнения RBJ Biquad | Построено `scripts/generate_charts.ps1` | **PASS** |
| `images/edu/03_Filter_Types_PK_LSC_HSC.png` | Обучающая (PK/LSC/HSC) | Уравнения RBJ Biquad | Построено `scripts/generate_charts.ps1` | **PASS** |
| `images/edu/05_Raw_to_Corrected_Pipeline.png` | Обучающая (Music) | `measurements/*` + `presets/03` | Построено `scripts/generate_charts.ps1` | **PASS** |
| `assets/hero_banner.png` | Обложка README | Декоративный баннер | Не является графиком АЧХ | **OK (баннер)** |
| `assets/eq_presets_preview.gif` | Устаревшая v2.0 | Скриншоты/ИИ v2.0 | **Не соответствует** актуальным профилям `01–03` | **FAIL (устаревший дубликат v2.0)** |
| `images/1_twitch_harman.png` | Устаревшая v2.0 | Нейросеть (v2.0) | **Не соответствует** `02_Daily_Twitch_YouTube.txt` | **FAIL (устаревший фейк-график v2.0)** |
| `images/2_bass_music.png` | Устаревшая v2.0 | Нейросеть (v2.0) | **Не соответствует** `03_Music_Reference.txt` | **FAIL (устаревший фейк-график v2.0)** |
| `images/3_cs2_steps.png` | Устаревшая v2.0 | Нейросеть (v2.0) | **Не соответствует** `01_CS2_Competitive.txt` | **FAIL (устаревший фейк-график v2.0)** |

---

## 4. Обнаруженные проблемы

1. **Устаревшие изображения и пресеты v2.0 в репозитории:**
   - В репозитории всё ещё присутствуют старые нейросетевые графики `images/1_twitch_harman.png`, `images/2_bass_music.png`, `images/3_cs2_steps.png`, `assets/eq_presets_preview.gif` и старые файлы `presets/1_FiiO_JT1_Twitch_Harman.txt`, `presets/2_FiiO_JT1_Bass_Music.txt`, `presets/3_FiiO_JT1_CS2_Steps.txt` (коммит `f0a8e68`). Они не используются в `README.md`, но создают путаницу.
2. **Неполные выноски фильтров на графиках `01–03`:**
   - В `scripts/generate_charts.ps1` на графиках `01–03` показаны 3 выноски (`110`, `220`, `3900/4000 Hz`), а активные фильтры `LSC 95 Hz` (`presets/01_CS2_Competitive.txt:2`), `LSC 70 Hz` (`presets/03_Music_Reference.txt:2`), `2400 Hz` и `5900 Hz` (строки 4–6/7) не имеют выносок на рисунке.
3. **Неиспользуемый файл `images/04_Comparison_KB006x_REW_Harman.png`:**
   - Лежит в `images/`, не упоминается в `README.md` (дублирует нумерацию `04_` с `04_Profiles_Comparison.png`).
4. **Непроверенные тесты:**
   - Реальное прослушивание на связке `FiiO JT1 + Topping DX1 II`: `[NOT RUN]`.
   - Попиксельное извлечение 5 кривых с `images/04_Profiles_Comparison.png`: `[NOT VERIFIED]`.
