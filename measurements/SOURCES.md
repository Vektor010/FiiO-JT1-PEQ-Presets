# Источники исходных измерений (FiiO JT1 & Harman 2018)

Все файлы в этой папке сохранены **без изменений** непосредственно с первоисточника `https://gadgetrytech.squig.link/headsets/` (раздел Headsets).

| Файл | Источник | Стенд / ПО | Дата исходного замера | Дата загрузки | Точки | Сглаживание | Нормализация в проекте |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `FiiO_JT1_L.txt` | `https://gadgetrytech.squig.link/headsets/data/FiiO%20JT1%20L.txt` | `KB006x Pinna Clone` / `REW V5.30 beta 1` (усреднение `L 4, L 5, L 7`) | `Nov 22, 2023` | `2026-12-28` | `481` (`20–20000 Hz`) | `1/24 octave` | `60.0 dB @ 500 Hz` (`raw 500 Hz = 81.854 dB`) |
| `FiiO_JT1_R.txt` | `https://gadgetrytech.squig.link/headsets/data/FiiO%20JT1%20R.txt` | `KB006x Pinna Clone` / `REW V5.30 beta 1` (усреднение `R 1, R 2, R 3`) | `Nov 22, 2023` | `2026-12-28` | `481` (`20–20000 Hz`) | `1/24 octave` | `60.0 dB @ 500 Hz` (`raw 500 Hz = 82.201 dB`) |
| `FiiO_FT1_L.txt` | `https://gadgetrytech.squig.link/headsets/data/FiiO%20FT1%20L.txt` | `KB006x Pinna Clone` / `REW V5.31.2` (усреднение `L1, L2, L3`, бонусный профиль FT1) | `Aug 13, 2024` | `2026-12-28` | `481` (`20–20000 Hz`) | `1/24 octave` | `60.0 dB @ 500 Hz` |
| `FiiO_FT1_R.txt` | `https://gadgetrytech.squig.link/headsets/data/FiiO%20FT1%20R.txt` | `KB006x Pinna Clone` / `REW V5.31.2` (усреднение `R1, R2, R3`, бонусный профиль FT1) | `Aug 13, 2024` | `2026-12-28` | `481` (`20–20000 Hz`) | `1/24 octave` | `60.0 dB @ 500 Hz` |
| `Harman_2018_Target.txt` | `https://gadgetrytech.squig.link/headsets/data/Harman%202018%20Target.txt` | Целевая кривая `Harman 2018 AE/OE` (совместима с `KB006x`) | — | `2026-12-28` | `957` (`19.999–20000 Hz`) | — | `60.0 dB @ 500 Hz` (`raw 500 Hz = 89.248 dB`) |
