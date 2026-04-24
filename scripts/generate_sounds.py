#!/usr/bin/env python3
"""Generates simple WAV sound effects for the Solitaire game."""
import wave, struct, math, os

PROJECT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SAMPLE_RATE = 44100
OUTPUT_DIR = os.path.join(PROJECT_DIR, "sounds")
os.makedirs(OUTPUT_DIR, exist_ok=True)

def write_wav(filename, samples):
    path = os.path.join(OUTPUT_DIR, filename)
    with wave.open(path, "w") as f:
        f.setnchannels(1)
        f.setsampwidth(2)
        f.setframerate(SAMPLE_RATE)
        f.writeframes(struct.pack(f"<{len(samples)}h", *samples))
    print(f"Wrote {path}")

def sine_tone(freq, duration, volume=0.4, attack=0.01, decay=0.05):
    n = int(SAMPLE_RATE * duration)
    attack_n = int(SAMPLE_RATE * attack)
    decay_n = int(SAMPLE_RATE * decay)
    samples = []
    for i in range(n):
        t = i / SAMPLE_RATE
        amp = volume
        if i < attack_n:
            amp *= i / attack_n
        elif i > n - decay_n:
            amp *= (n - i) / decay_n
        s = amp * math.sin(2 * math.pi * freq * t)
        samples.append(int(s * 32767))
    return samples

def mix(*sample_lists):
    length = max(len(s) for s in sample_lists)
    result = [0] * length
    for sl in sample_lists:
        for i, v in enumerate(sl):
            result[i] += v
    peak = max(abs(v) for v in result) or 1
    scale = min(1.0, 32767 / peak)
    return [int(v * scale) for v in result]

# card_flip.wav - short mid-frequency click
flip = sine_tone(800, 0.04, 0.5, 0.002, 0.035)
flip2 = sine_tone(600, 0.06, 0.3, 0.002, 0.055)
write_wav("card_flip.wav", mix(flip, flip2))

# card_place.wav - soft thud
place = sine_tone(300, 0.08, 0.6, 0.003, 0.07)
place2 = sine_tone(200, 0.1, 0.3, 0.003, 0.09)
write_wav("card_place.wav", mix(place, place2))

# card_deal.wav - light swish (higher freq, shorter)
deal = sine_tone(1000, 0.03, 0.3, 0.001, 0.025)
deal2 = sine_tone(700, 0.04, 0.2, 0.001, 0.035)
write_wav("card_deal.wav", mix(deal, deal2))

# win_fanfare.wav - ascending chord sequence
c4  = sine_tone(261.63, 0.25, 0.35)
e4  = sine_tone(329.63, 0.25, 0.35)
g4  = sine_tone(392.00, 0.30, 0.35)
c5  = sine_tone(523.25, 0.40, 0.40)

def offset(samples, delay_sec):
    pad = [0] * int(SAMPLE_RATE * delay_sec)
    return pad + samples

fanfare = mix(
    offset(c4, 0.0),
    offset(e4, 0.1),
    offset(g4, 0.2),
    offset(c5, 0.35),
)
write_wav("win_fanfare.wav", fanfare)

print("All sounds generated.")
