# Supplying evidence to an instrument

The agent obtains artifacts and observations with the tools available in its environment. These scripts analyze local inputs; they do not open a browser, fetch resources, execute HTML, take screenshots, run interactions or export documents. Supply a screenshot, an HTML/text file, measured observations or a structured declaration. PDF pages and video frames can be supplied as images; obtain their text, timing or interaction evidence separately when the question needs it.

Paths below are relative to the installed design skill. Use the installed script's absolute path from your project. Commands return JSON on stdout or at `--output`; errors exit nonzero. Run `node scripts/design-tools.mjs catalog` or `--help` for the authoritative command list and exact JSON input field schemas.

## Inputs and dependencies

| Input | Supported evidence | Runtime |
|---|---|---|
| Observations/declarations JSON | Selected supplied fields and arithmetic | Node.js 20+ |
| Text or Markdown | Text counts/repeated strings; Markdown is treated as text | Node.js 20+ |
| HTML source | Source text, headings, label/control attributes, language and media declarations | Node.js 20+ and Python 3 |
| PNG, JPEG, WebP, GIF | Decoded image variation and derived inspection views | Node.js 20+, Python 3 and Pillow |
| RGBA JSON | Supplied bounded pixels; no decoder required | Node.js 20+ |
| Appearance feature JSON | Frozen first-impression estimates from the profile recipe | Node.js 20+ and Python 3 |

HTML extraction uses Python's standard library. Image decoding uses the established Pillow library rather than a custom decoder. Install Pillow in the Python environment when needed; `DESIGN_TOOLS_PYTHON` selects another interpreter. JSON/text tools except `appearance` do not need Python. Neither path needs a browser installation or an analysis service.

Each instrument needs only the evidence its question requires. Source HTML cannot establish layout, computed paint, actual pointer reception or motion. Supplied observations can come from a browser, native app, design tool, screenshot annotations or another source. Record the collection method, artifact/state, viewport/crop and coordinate units in `scope`; keep estimates distinct from measurements. Missing evidence is unmeasured or rejected, never an empty success.

## HTML and text

```sh
node scripts/design-tools.mjs inspect screen.html --tools copy,access,media --output source-report.json
node scripts/design-tools.mjs inspect article.md --tools copy
```

HTML's default instruments are `copy,access,media`; text defaults to `copy`. Hidden-by-CSS source text can appear in the inventory. Scripts, styles, templates and head text are excluded; scripts and external resources are not executed or fetched. This is a source parser: it ends the head where a browser does, with or without `</head>`, and makes no other tree repair or accessible-name computation. When the source holds no body text, headings, controls or media — a page its scripts build, for instance — `coverage.bodyContent` is false and `coverage.unmeasured` says what was not read. Labels and attributes are candidates, not complete accessible names. Hidden inputs are excluded from action candidates. Declared image dimensions do not establish actual rendered dimensions or crop.

## Supplied observations

```sh
node scripts/design-tools.mjs inspect observations.json --tools geometry,visibility --spec plan.json --output report.json
```

Run `node scripts/design-tools.mjs catalog` (or `--help`) for the exact JSON input field schemas per instrument (`geometry`, `visibility`, `copy`, `typography`, `color`, `access`, `targets`, `media`, `motion`) and for optional `plan` (`--spec plan.json` or inline `plan`).

Evidence semantics and missing-data limits:

- **Geometry and plans:** The caller names relationships, competitors and facts needed together. Boxes use shared pixel coordinates (CSS pixels or image pixels; convert other units first and record the conversion) with finite nonnegative dimensions. Geometry retains pixel gaps when `fontSize` is absent and returns null em distances.
- **Visibility:** Requires a viewport and observed `visible` booleans. Supply `visibleBox` when evidence establishes the area remaining after ancestor clipping; without it, viewport containment is reported while ancestor clipping and full co-visibility remain unmeasured unless another known failure settles the result. Select the information itself (not empty container padding, and include relevant disclosure or units). Boxes do not establish paint occlusion or internal glyph clipping.
- **Copy, typography, color, targets, motion:** Text records need not have unique parent IDs (fragmented text can share an element); line counts and fonts are never inferred from source. Color supports opaque `rgb()/rgba()` samples; unsupported, translucent, or layered paint stays unmeasured, and an empty `paintEffects` array is an explicit claim about inspected coverage. Target boxes alone do not establish hit reception; missing pointer samples are listed explicitly. Timing records establish only their supplied state.

## Images

```sh
node scripts/design-tools.mjs image screenshot.png --artifacts views --output image-report.json
```

Descriptors use supplied image pixels, composited over white and downsampled with Pillow LANCZOS to a maximum edge of 512. Reports record decoder/version/resampling; compare matched crops, content and analysis parameters. EXIF orientation is applied; embedded ICC profiles are not transformed. GIF uses the first frame, not temporal behavior. SVG rasterization belongs to acquisition: supply a raster image.

`--artifacts` writes an edge-map SVG plus grayscale, blur and thumbnail PNGs for native images. These are transforms of supplied pixels, not new captures or eyesight simulations. Map colors normalize within each image; numeric magnitudes are needed for comparisons across maps. `--edge-threshold` (0.08) and `--tile-size` (16 analysis pixels) are descriptor parameters, not quality thresholds.

A decoder-free input is `{"width":2,"height":2,"data":[...16 integer RGBA bytes...]}`. Dimensions must be positive and maximum edge 512; alpha is composited over white. The supplied resolution is retained. No original size, frame or resampling provenance is inferred. RGBA analysis can emit the edge map; other views require a native image.

For historical homepage first impressions, read [calibration and scope](calibration.md), then optionally run `node scripts/design-tools.mjs appearance screenshot.png`. It reports four separate estimates and the native image features; it needs Python and Pillow, with no scientific-computing dependency. A supplied `{"features":{...}}` object also works, including on stdin, using Python's standard library. Match the feature names and recipe in the [frozen profile](../../scripts/appearance-profile.json) and [extractor](../../scripts/appearance.py); the caller owns feature provenance. A generic 512px RGBA view cannot reproduce features independently resized from the original at 128/256/512px. The raw `image` command remains a descriptor without these empirical estimates.

## Structured declarations

Invoke `node scripts/design-tools.mjs <command> input.json` (`journey`, `data`, `timeline`, `content`, `survey`, `viewing`, `palette`); JSON/text inputs also accept `-` for stdin. Run `catalog` or `--help` for exact JSON input field schemas. Missing, duplicate, or unknown IDs and invalid numeric values fail where they bind the computation.

Interpretation limits by command:

- `journey`: unreachable destinations retain `reachable:false` and null cost; declared routes do not predict human effort.
- `data`: independent source values and mark coordinates are caller-owned; optional `proportional` checks length/area/count against supplied references.
- `timeline`: milliseconds; zero exposure has no defined reading rate and no recommended timing or comprehension verdict is emitted.
- `content`: presence and prerequisite order only; missing items remain missing.
- `survey`: actual responses, separate axes, and missingness; no fabricated participants or composite score.
- `viewing`: geometric angular size only, never a legibility threshold.
- `palette`: opaque six-digit sRGB, Oklab/OKLCH distances, and contrast ([Ottosson's equations](https://bottosson.github.io/posts/oklab/)); no aesthetic or semantic verdict.

## Comparisons

```sh
node scripts/design-tools.mjs compare before.json --other after.json
```

Comparison matches object keys and arrays of unique IDs, plus positional numeric arrays. Identity changes, unalignable arrays and nonnumeric changes remain explicit. Keep source reports and use stable named entities. Changed state, units, decoder or crop can make a comparison inappropriate.
