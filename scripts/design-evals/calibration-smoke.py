#!/usr/bin/env python3
"""Run the three calibration scripts end to end on made-up data, offline.

Writes noise in the shapes they read (1506 homepage images with ratings, VSGUI-style
search CSVs, 420 external screens with averaged ratings) into a fresh directory, runs
every command of site-, search- and external-calibration.py, and checks that each
writes its report and that a second final evaluation is refused. The numbers mean
nothing: this checks that the scripts run, never what they measure. Needs Pillow,
NumPy, SciPy and scikit-learn in the Python that runs it.
"""

from __future__ import annotations

import csv
import json
import random
import subprocess
import sys
import tempfile
from pathlib import Path

from PIL import Image

HERE = Path(__file__).resolve().parent
AXES = ["complexity", "aesthetics", "craftsmanship", "novelty", "technical-condition"]
SITE_SOURCES = ["AVI_14", "CHI_13", "CHI_15", "IJHCS_12", "CHI_20", "ICWE_19"]


def noise(rng: random.Random, path: Path, width: int, height: int) -> None:
    image = Image.new("RGB", (width, height))
    image.putdata(
        [
            (rng.randrange(256), rng.randrange(256), rng.randrange(256))
            for _ in range(width * height)
        ]
    )
    image.save(path)


def write_csv(path: Path, rows: list[dict[str, str]]) -> None:
    with path.open("w", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def site_data(rng: random.Random, root: Path) -> None:
    images, ratings, out = root / "images", root / "ratings", root / "out"
    for folder in (images, ratings, out):
        folder.mkdir(parents=True)
    (out / "calibration-plan.json").write_text('{"plan": "synthetic"}\n')
    names = [f"{SITE_SOURCES[i % 6]}_{i:04d}.png" for i in range(1506)]
    for i, name in enumerate(names):
        noise(rng, images / name, 24 + i % 7, 18 + i % 5)
    # Exact copies across splits take the duplicate-grouping and exclusion paths.
    for original, copy in [(0, 4), (1, 3), (6, 10)]:
        (images / names[copy]).write_bytes((images / names[original]).read_bytes())
    for axis in AXES:
        with (ratings / f"{axis}.tsv").open("w") as stream:
            for name in names:
                values = [str(rng.randint(1, 7)) for _ in range(8)]
                stream.write("\t".join([name, *values, "NA"]) + "\n")


def search_data(rng: random.Random, root: Path) -> None:
    data, out = root / "data", root / "out"
    (data / "vsgui10k-images").mkdir(parents=True)
    out.mkdir()
    (out / "search-plan.json").write_text('{"plan": "synthetic"}\n')
    originals = (
        [f"AVI_14_{i}.png" for i in range(10)]
        + [f"CHI_15_{i}.png" for i in range(10)]
        + [f"CHI_13_{i}.png" for i in range(12)]
        + [f"webpages_clean_{i}.png" for i in range(8)]
        + [f"webpages_withad_{i}.png" for i in range(8)]
    )
    targets: list[dict[str, str]] = []
    metrics: list[dict[str, str]] = []
    fixations: list[dict[str, str]] = []
    for n, original in enumerate(originals):
        image = f"u{n:03d}.png"
        noise(rng, data / "vsgui10k-images" / image, 16, 12)
        metrics.append(
            {"img_name": image}
            | {m: f"{rng.random():.4f}" for m in ["m4_0", "m5_0", "m7_0", "m8_0"]}
        )
        for target in range(2):
            targets.append(
                {"ueyes_img_name": image, "tgt_id": str(target), "img_name": original}
            )
            geometry = {
                "tgt_width": f"{0.05 + 0.01 * target:.3f}",
                "tgt_height": f"{0.04 + 0.01 * (n % 3):.3f}",
                "scale_x": "0.9",
                "scale_y": "0.8",
                "tgt_x": f"{0.1 + 0.01 * n:.3f}",
                "tgt_y": f"{0.2 + 0.005 * n:.3f}",
                "tgt_text": "Sign in" if target else "Search the catalogue",
            }
            for block, cue in enumerate(["i", "t", "tc"]):
                for person in range(20):
                    absent = (n + block + person) % 17 == 0
                    for frame in range(2):
                        fixations.append(
                            {
                                "category": "web",
                                "img_type": "2",
                                "pid": f"p{person}",
                                "balanced_block_id": str(block),
                                "new_img_name": f"new-{image}",
                                "tgt_id": str(target),
                                "TIME": f"{rng.uniform(0.5, 9.0) + frame:.3f}",
                                "FPOGD": f"{rng.uniform(0.05, 0.4):.3f}",
                                "absent": str(absent),
                                "img_name": image,
                                "cue": cue,
                                **geometry,
                            }
                        )
    # A train screenshot reused in the test split, and a row outside the web category.
    copy = data / "vsgui10k-images" / "u040.png"
    copy.write_bytes((data / "vsgui10k-images" / "u000.png").read_bytes())
    fixations.append({**fixations[0], "category": "mobile"})
    write_csv(data / "vsgui10k_targets.csv", targets)
    write_csv(data / "vsgui10k_aim_results.csv", metrics)
    write_csv(data / "vsgui10k_fixations.csv", fixations)


def external_data(rng: random.Random, root: Path) -> None:
    (root / "images").mkdir(parents=True)
    rows: list[dict[str, str]] = []
    for i in range(420):
        noise(rng, root / "images" / f"screen{i:03d}.png", 30, 40 + i % 30)
        rows.append(
            {"filename": f"screen{i:03d}.png", "genre": ["news", "shop"][i % 2]}
        )
    (root / "sample-freeze.json").write_text(json.dumps({"rows": rows}) + "\n")
    (root / "external-plan.json").write_text('{"plan": "synthetic"}\n')
    # The first file repeats five IDs of the second with the same ratings, which is allowed.
    for part, ids in enumerate([range(0, 215), range(210, 420)]):
        with (root / f"ratings.avg.{part}.txt").open("w") as stream:
            stream.write("stimulusId\tAE\tUS\tTRU\n")
            for i in ids:
                values = [f"{((i * 37 + k * 11) % 100) / 25 - 2:.3f}" for k in range(3)]
                stream.write("\t".join([f"screen{i:03d}.png", *values]) + "\n")


def run(script: str, *args: str | Path) -> None:
    print(f"$ {script} {args[0]}", flush=True)
    subprocess.run([sys.executable, str(HERE / script), *map(str, args)], check=True)


def main() -> None:
    with tempfile.TemporaryDirectory(prefix="calibration-smoke-") as directory:
        check(Path(directory))
    print("Calibration smoke: PASS")


def check(work: Path) -> None:
    rng = random.Random(7)
    site, search, external = work / "site", work / "search", work / "external"
    site_data(rng, site)
    search_data(rng, search)
    external_data(rng, external)
    run(
        "site-calibration.py",
        "extract",
        "--out",
        site / "out",
        "--images",
        site / "images",
        "--ratings",
        site / "ratings",
    )
    run("site-calibration.py", "tune", "--out", site / "out")
    run("site-calibration.py", "evaluate", "--out", site / "out")
    run(
        "search-calibration.py",
        "prepare",
        "--out",
        search / "out",
        "--data",
        search / "data",
    )
    run("search-calibration.py", "tune", "--out", search / "out")
    run("search-calibration.py", "evaluate", "--out", search / "out")
    models = site / "out" / "frozen-models.json"
    run("external-calibration.py", "extract", "--root", external, "--models", models)
    run("external-calibration.py", "evaluate", "--root", external)
    reports = [
        site / "out" / "test-report.json",
        site / "out" / "test-predictions.json",
        search / "out" / "search-test-report.json",
        search / "out" / "search-test-predictions.json",
        external / "external-report.json",
        external / "external-predictions.json",
    ]
    missing = [str(p.relative_to(work)) for p in reports if not p.is_file()]
    if missing:
        raise SystemExit(f"Calibration smoke: FAIL: no {', '.join(missing)}")
    again = subprocess.run(
        [
            sys.executable,
            str(HERE / "site-calibration.py"),
            "evaluate",
            "--out",
            str(site / "out"),
        ],
        capture_output=True,
        text=True,
    )
    if again.returncode == 0 or "already evaluated" not in again.stderr:
        raise SystemExit(
            "Calibration smoke: FAIL: a second final evaluation was not refused\n"
            + again.stderr
        )


if __name__ == "__main__":
    main()
