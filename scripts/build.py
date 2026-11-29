#!/usr/bin/env python3
"""Generate the complete UTF-8 TSV. Python is a maintainer dependency only."""
import argparse
from pathlib import Path

PUNCTUATION = {
    '￥': ['$'],
    '·': ['`'],
    '—': ['_'],
    '…': ['^'],
    '〕': [']'],
    '〔': ['['],
    '』': ['}'],
    '『': ['{'],
    '」': [']'],
    '「': ['['],
    '〉': ['>'],
    '〈': ['<'],
    '》': ['>'],
    '《': ['<'],
    '】': [']'],
    '【': ['['],
    '）': [')'],
    '（': ['('],
    '’': ["'"],
    '‘': ["'"],
    '”': ['"'],
    '“': ['"'],
    '！': ['!'],
    '？': ['?'],
    '：': [':'],
    '；': [';'],
    '、': ['/', '\\'],
    '。': ['.'],
    '，': [','],
}


def write_table(path, rows):
    with path.open("w", encoding="utf-8") as output:
        for text in sorted(rows, key=lambda value: value.encode("utf-8")):
            for code in sorted(set(rows[text])):
                output.write(f"{text}\t{code}\n")

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    rows = {}
    for line in args.source.read_text(encoding="utf-8").splitlines():
        fields = line.split("\t")
        if len(fields) >= 2 and len(fields[0]) == 1 and fields[1].isascii() and fields[1]:
            rows.setdefault(fields[0], set()).add(fields[1])
    rows.update(PUNCTUATION)
    write_table(args.output, rows)
    print(f"wrote {len(rows)} characters")


if __name__ == "__main__":
    main()
