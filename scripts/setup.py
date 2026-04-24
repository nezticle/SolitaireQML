#!/usr/bin/env python3
"""Downloads all 52 card SVGs + card back from Wikimedia Commons."""
import os, time, urllib.request, urllib.error

PROJECT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = "https://commons.wikimedia.org/wiki/Special:FilePath"
CARDS_DIR = os.path.join(PROJECT_DIR, "cards")
os.makedirs(CARDS_DIR, exist_ok=True)

RANK_NAMES = {
    "A": "Ace", "2": "2", "3": "3", "4": "4", "5": "5",
    "6": "6", "7": "7", "8": "8", "9": "9", "10": "10",
    "J": "Jack", "Q": "Queen", "K": "King",
}
RANKS = ["A","2","3","4","5","6","7","8","9","10","J","Q","K"]
SUITS = {"C": "clubs", "D": "diamonds", "H": "hearts", "S": "spades"}

HEADERS = {
    "User-Agent": "SolitaireQML/1.0 (personal project; andy.nichols@qt.io)",
    "Accept": "image/svg+xml,*/*",
}

def download(url, dest, retries=4):
    delay = 2.0
    for attempt in range(retries):
        try:
            req = urllib.request.Request(url, headers=HEADERS)
            with urllib.request.urlopen(req, timeout=30) as r, open(dest, "wb") as f:
                f.write(r.read())
            return True
        except urllib.error.HTTPError as e:
            if e.code == 429:
                print(f"  rate-limited, waiting {delay:.0f}s...")
                time.sleep(delay)
                delay *= 2
            else:
                print(f"  HTTP {e.code}: {e.reason}")
                return False
        except Exception as ex:
            print(f"  error: {ex}")
            time.sleep(delay)
            delay *= 2
    return False

downloaded = 0
skipped = 0
failed = []

all_files = []
for rank in RANKS:
    for suit_short, suit_name in SUITS.items():
        fname = f"{rank}{suit_short}.svg"
        wikiname = f"{RANK_NAMES[rank]}_of_{suit_name}.svg"
        all_files.append((fname, wikiname))
all_files.append(("back.svg", "Card_back_01.svg"))

for fname, wikiname in all_files:
    dest = os.path.join(CARDS_DIR, fname)
    if os.path.exists(dest) and os.path.getsize(dest) > 100:
        skipped += 1
        continue
    url = f"{BASE}/{wikiname}"
    print(f"Downloading {fname} ...", end=" ", flush=True)
    if download(url, dest):
        print("ok")
        downloaded += 1
        time.sleep(0.8)   # polite delay between requests
    else:
        print("FAILED")
        failed.append(fname)

total = len([f for f in os.listdir(CARDS_DIR) if f.endswith(".svg")])
print(f"\nDone. {downloaded} downloaded, {skipped} skipped, {len(failed)} failed. {total} SVG files in cards/")
if failed:
    print("Failed files:", ", ".join(failed))
    print("Re-run setup.py to retry failed downloads.")
