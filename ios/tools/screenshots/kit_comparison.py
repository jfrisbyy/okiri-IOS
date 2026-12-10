#!/usr/bin/env python3
"""Side-by-side comparisons of the native kit's boards and the app's own screenshots.

    python3 ios/tools/screenshots/kit_comparison.py <screenshots dir> [design/native-kit/comparison]

Left: the phone cropped from a kit board (design/native-kit/references). Right: the capture the
simulator run produced for the same screen (ios/OkiriUITests/NativeKitScreenshotTests.swift, exported
by export_attachments.py). One JPEG per pair, named after the screen. Pairs whose screenshot is
missing are skipped and listed.
"""
import os
import sys

from PIL import Image, ImageDraw, ImageFont

REFS = os.path.join(os.path.dirname(__file__), "..", "..", "..", "design", "native-kit", "references")

# name: (board file, crop box on the board (left, top, right, bottom), screenshot stem, caption)
PAIRS = {
    "01-home": ("navigation/menus.jpg", (45, 118, 461, 970), "01-home", "For you"),
    "02-account-menu": ("navigation/menus.jpg", (491, 118, 907, 970), "02-account-menu", "Account menu"),
    "03-feed-picker": ("navigation/menus.jpg", (937, 118, 1353, 970), "03-feed-picker", "Feed menu"),
    "04-my-learning": ("navigation/profiles.jpg", (46, 119, 554, 1163), "04-my-learning", "Personal learning"),
    "05-filter-label": ("navigation/classroom.jpg", (491, 118, 907, 970), "05-filter-label", "Class and filter label"),
    "10-post-picture": ("motion/portrait.jpg", None, "10-post-07", "Picture post, captions on the picture"),
    "10-post-wide": ("motion/wide.jpg", None, "10-post-05", "Wide post and the next post's peek"),
    "20-creator-page": ("navigation/profiles.jpg", (585, 119, 1095, 1163), "20-creator-page", "Creator catalogue"),
    "30-reader": ("interaction/reading.jpg", (832, 162, 1202, 921), "30-reader", "Reader"),
    "40-player-portrait": ("interaction/player.jpg", (45, 170, 481, 1064), "40-player-portrait", "Player, portrait"),
    "41-player-portrait-transcript": ("interaction/player.jpg", (506, 170, 942, 1064),
                                      "41-player-portrait-transcript", "Player, transcript"),
    "42-player-landscape": ("interaction/player.jpg", (45, 1147, 942, 1585), "42-player-landscape", "Player, landscape"),
    "50-speech-incoming-call": ("interaction/speaking.jpg", (43, 162, 413, 921), "50-speech-incoming-call", "Incoming call"),
    "51-speech-live-call": ("interaction/speaking.jpg", (437, 162, 807, 921), "51-speech-live-call", "Live conversation"),
    "52-speak-prompt": ("interaction/speaking.jpg", (832, 162, 1202, 921), "53-speak-prompt", "Open speaking prompt"),
    "61-practice": ("formats/lessons-scenarios.jpg", (28, 100, 402, 867), "10-post-04", "Micro practice in the feed"),
    "62-scenario": ("formats/lessons-scenarios.jpg", (808, 100, 1182, 867), "62-scenario", "Scenario"),
    "70-news-photo": ("formats/news-discovery.jpg", (28, 100, 402, 867), "70-news-photo", "News, photo-led"),
    "71-news-brief": ("formats/news-discovery.jpg", (418, 100, 792, 867), "71-news-brief", "News brief"),
    "72-discovery": ("formats/news-discovery.jpg", (1198, 100, 1572, 867), "10-post-06", "Discovery field note"),
    "73-story": ("interaction/reading.jpg", (832, 162, 1202, 921), "10-post-12", "Illustrated excerpt"),
}

HEIGHT = 900
GAP = 28
MARGIN = 24
LABEL = 72


def fit(image, height):
    width = round(image.width * height / image.height)
    return image.convert("RGB").resize((width, height), Image.LANCZOS)


def compose(board, shot, caption, out):
    left, right = fit(board, HEIGHT), fit(shot, HEIGHT)
    canvas = Image.new("RGB", (MARGIN * 2 + left.width + GAP + right.width, MARGIN * 2 + HEIGHT + LABEL), "#f4f1e8")
    canvas.paste(left, (MARGIN, MARGIN))
    canvas.paste(right, (MARGIN + left.width + GAP, MARGIN))
    draw = ImageDraw.Draw(canvas)
    try:
        font = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 20)
    except OSError:
        font = ImageFont.load_default()
    y = MARGIN + HEIGHT + 12
    # The column labels on one line, the screen's name under them (a long name ran into the right label).
    draw.text((MARGIN, y), "Kit board", fill="#25382f", font=font)
    draw.text((MARGIN + left.width + GAP, y), "Okiri iOS (simulator)", fill="#25382f", font=font)
    draw.text((MARGIN, y + 28), caption, fill="#5f655b", font=font)
    canvas.save(out, "JPEG", quality=84)


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    shots = sys.argv[1]
    out_dir = sys.argv[2] if len(sys.argv) > 2 else os.path.join(REFS, "..", "comparison")
    os.makedirs(out_dir, exist_ok=True)
    missing = []
    for name, (board_file, box, stem, caption) in sorted(PAIRS.items()):
        shot_path = os.path.join(shots, stem + ".png")
        if not os.path.exists(shot_path):
            missing.append(stem)
            continue
        board = Image.open(os.path.join(REFS, board_file))
        if box:
            board = board.crop(box)
        compose(board, Image.open(shot_path), caption, os.path.join(out_dir, name + ".jpg"))
        print("wrote", name + ".jpg")
    if missing:
        print("no screenshot for:", ", ".join(missing))


if __name__ == "__main__":
    main()
