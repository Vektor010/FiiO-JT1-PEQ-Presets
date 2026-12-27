#!/usr/bin/env python3
"""
Reproducible RBJ Biquad PEQ verification script for FiiO JT1.
Uses only Python 3 standard library (no external packages required).
Computes combined EQ transfer function, max positive gain, safety margin,
and RMSE vs Harman 2018 Target across fs = 48000, 96000, 192000 Hz.
"""

import math
import os
import re


def parse_fr(path):
    pts = []
    with open(path, "r", encoding="utf-8") as f:
        for line in f:
            m = re.match(r"^\s*([0-9]+(?:\.[0-9]+)?)\s+([-+]?[0-9]+(?:\.[0-9]+)?)", line)
            if m:
                pts.append((float(m.group(1)), float(m.group(2))))
    return pts


def interp_fr(pts, freq):
    if freq <= pts[0][0]:
        return pts[0][1]
    if freq >= pts[-1][0]:
        return pts[-1][1]
    for i in range(len(pts) - 1):
        f0, db0 = pts[i]
        f1, db1 = pts[i + 1]
        if f0 <= freq <= f1:
            t = (math.log10(freq) - math.log10(f0)) / (math.log10(f1) - math.log10(f0))
            return db0 + t * (db1 - db0)
    return 0.0


def parse_eq_file(path):
    preamp = 0.0
    filters = []
    with open(path, "r", encoding="utf-8") as f:
        for line in f:
            pm = re.match(r"^\s*Preamp:\s*([-+]?[0-9]+(?:\.[0-9]+)?)\s*dB", line, re.I)
            if pm:
                preamp = float(pm.group(1))
                continue
            fm = re.match(
                r"^\s*Filter\s+\d+:\s+(ON|OFF)\s+(PK|LSC|HSC)\s+Fc\s+([0-9]+(?:\.[0-9]+)?)\s*Hz\s+Gain\s+([-+]?[0-9]+(?:\.[0-9]+)?)\s*dB\s+Q\s+([0-9]+(?:\.[0-9]+)?)",
                line,
                re.I,
            )
            if fm and fm.group(1).upper() == "ON":
                filters.append((fm.group(2).upper(), float(fm.group(3)), float(fm.group(4)), float(fm.group(5))))
    return preamp, filters


def biquad_db(ftype, fc, gain_db, q, freq, fs=48000.0):
    if abs(gain_db) < 1e-9:
        return 0.0
    a_amp = 10.0 ** (gain_db / 40.0)
    w0 = 2.0 * math.pi * fc / fs
    cos_w0 = math.cos(w0)
    sin_w0 = math.sin(w0)
    alpha = sin_w0 / (2.0 * q)

    if ftype == "PK":
        b0 = 1.0 + alpha * a_amp
        b1 = -2.0 * cos_w0
        b2 = 1.0 - alpha * a_amp
        a0 = 1.0 + alpha / a_amp
        a1 = -2.0 * cos_w0
        a2 = 1.0 - alpha / a_amp
    elif ftype == "LSC":
        sq_a = math.sqrt(a_amp)
        b0 = a_amp * ((a_amp + 1.0) - (a_amp - 1.0) * cos_w0 + 2.0 * sq_a * alpha)
        b1 = 2.0 * a_amp * ((a_amp - 1.0) - (a_amp + 1.0) * cos_w0)
        b2 = a_amp * ((a_amp + 1.0) - (a_amp - 1.0) * cos_w0 - 2.0 * sq_a * alpha)
        a0 = (a_amp + 1.0) + (a_amp - 1.0) * cos_w0 + 2.0 * sq_a * alpha
        a1 = -2.0 * ((a_amp - 1.0) + (a_amp + 1.0) * cos_w0)
        a2 = (a_amp + 1.0) + (a_amp - 1.0) * cos_w0 - 2.0 * sq_a * alpha
    elif ftype == "HSC":
        sq_a = math.sqrt(a_amp)
        b0 = a_amp * ((a_amp + 1.0) + (a_amp - 1.0) * cos_w0 + 2.0 * sq_a * alpha)
        b1 = -2.0 * a_amp * ((a_amp - 1.0) + (a_amp + 1.0) * cos_w0)
        b2 = a_amp * ((a_amp + 1.0) + (a_amp - 1.0) * cos_w0 - 2.0 * sq_a * alpha)
        a0 = (a_amp + 1.0) - (a_amp - 1.0) * cos_w0 + 2.0 * sq_a * alpha
        a1 = 2.0 * ((a_amp - 1.0) - (a_amp + 1.0) * cos_w0)
        a2 = (a_amp + 1.0) - (a_amp - 1.0) * cos_w0 - 2.0 * sq_a * alpha
    else:
        raise ValueError(f"Unsupported filter type: {ftype}")

    w = 2.0 * math.pi * freq / fs
    cw1, sw1 = math.cos(-w), math.sin(-w)
    cw2, sw2 = math.cos(-2.0 * w), math.sin(-2.0 * w)

    nr = b0 + b1 * cw1 + b2 * cw2
    ni = b1 * sw1 + b2 * sw2
    dr = a0 + a1 * cw1 + a2 * cw2
    di = a1 * sw1 + a2 * sw2

    mag2 = (nr * nr + ni * ni) / (dr * dr + di * di)
    return 10.0 * math.log10(mag2)


def main():
    base_dir = os.path.dirname(os.path.abspath(__file__))
    meas_dir = os.path.join(base_dir, "measurements")

    l_pts = parse_fr(os.path.join(meas_dir, "FiiO_JT1_L.txt"))
    r_pts = parse_fr(os.path.join(meas_dir, "FiiO_JT1_R.txt"))
    h_pts = parse_fr(os.path.join(meas_dir, "Harman_2018_Target.txt"))

    l500 = interp_fr(l_pts, 500.0)
    r500 = interp_fr(r_pts, 500.0)
    h500 = interp_fr(h_pts, 500.0)

    eq_files = [
        os.path.join("presets", "01_CS2_Competitive.txt"),
        os.path.join("presets", "02_Daily_Twitch_YouTube.txt"),
        os.path.join("presets", "03_Music_Reference.txt"),
    ]

    for fname in eq_files:
        preamp, filters = parse_eq_file(os.path.join(base_dir, fname))
        print(f"\n=== {fname} (Preamp={preamp:.1f} dB, Bands={len(filters)}) ===")
        for fs in (48000.0, 96000.0, 192000.0):
            max_gain = -999.0
            max_freq = 0.0
            for i in range(1001):
                f = 20.0 * (1000.0 ** (i / 1000.0))
                g = sum(biquad_db(ft, fc, gain, q, f, fs) for ft, fc, gain, q in filters)
                if g > max_gain:
                    max_gain = g
                    max_freq = f
            margin = -preamp - max_gain
            print(f"  fs={int(fs)} Hz: MaxBoost={max_gain:+.3f} dB @ {max_freq:.1f} Hz | Margin={margin:+.3f} dB")

        # RMSE vs Harman 2018 (20 Hz - 8000 Hz) at fs=48000 Hz
        sq_errs = []
        for f, _ in l_pts:
            if 20.0 <= f <= 8000.0:
                avg = ((interp_fr(l_pts, f) - l500 + 60.0) + (interp_fr(r_pts, f) - r500 + 60.0)) / 2.0
                harman = interp_fr(h_pts, f) - h500 + 60.0
                eq_db = sum(biquad_db(ft, fc, gain, q, f, 48000.0) for ft, fc, gain, q in filters)
                sq_errs.append(((avg + eq_db) - harman) ** 2)
        rmse = math.sqrt(sum(sq_errs) / len(sq_errs))
        print(f"  RMSE (20-8000 Hz vs Harman 2018): {rmse:.3f} dB")


if __name__ == "__main__":
    main()
