# _1523_ZTTS_Spark-TTS_CLI — Pascal Command-Line Demo for zTTS-Spark-TTS

This demo follows the `_1500_TTS_CLI` layout from the author's `TTSPascal_Demo` and was adapted for the single-backend zTTS-Spark-TTS project:

- Program and output names use `_1523_ZTTS_Spark-TTS_CLI`.
- `info` / `list_engines` assertions require exactly one engine (`>= 1`); `list_voices_spark-tts`, `synth_spark-tts` and `workers_ready` check only the `spark-tts` backend.
- Default engine is `spark-tts`, the output WAV is `pascal_spark-tts_demo.wav`, and the default text is a zTTS-Spark-TTS single-backend test sentence (Chinese).

## Usage

```powershell
$env:TTS_LAB_ROOT = '<data-root>'      # data root that already has models and the venv
$env:TTS_LF_PYTHON = '<Python310+>\python.exe'
.\_1523_ZTTS_Spark-TTS_CLI.exe --auto
.\_1523_ZTTS_Spark-TTS_CLI.exe --synth --engine=spark-tts --text="Hello, this is the Pascal-to-LingoFuse synthesis test for the zTTS-Spark-TTS single-backend speech service."
```

- `--auto` runs 10 checks: `service_ready`, `client_connect`, `info`, `list_engines`, `list_voices_spark-tts`, `synth_spark-tts`, `error_unknown_engine`, `error_empty_text`, `workers_ready`, `service_stopped`.
- Results are written beside the exe: `_1523_ZTTS_Spark-TTS_CLI_result.json` and `_1523_ZTTS_Spark-TTS_CLI_run.log`; the WAV goes to the service `out_dir`.
- Verified on Windows x64 with FPC 3.2.2: `RESULT: 10/10 PASS`, exit 0; evidence in `source-data/demo/`.

## Build

See `scripts/build_pascal_demo.ps1` and `docs/BUILD_AND_RUN.md`. Requires FPC 3.2.2, the Z core Pascal units and the LingoFuse Pascal bindings. The four LingoFuse native DLLs must be beside the executable (`scripts/fetch_runtime.ps1` copies them from `deploy/`).

```powershell
powershell -ExecutionPolicy Bypass -File scripts\fetch_runtime.ps1 -Source <lingofuse-root>\Binary
powershell -ExecutionPolicy Bypass -File scripts\build_pascal_demo.ps1
```

The `.lpi` project file is generated and kept in sync by `pmmake` from `demos\pascal\pmmake.pms`.

## Lazarus + FPC native GUI demos (8, distinct showcase themes)

Besides the CLI self-test, this repository ships eight standalone Lazarus / FPC (LCL) desktop GUI demos built around the **Spark Podcast Lab** theme.

- All eight share one LingoFuse `TTS` / `ipc:tts` endpoint, `TTSGui.Core.pas`, and the same `.lfm` + `.pas` development route, while each has its own palette, gradient header artwork, layout and workflow: 5 core workbenches (Studio / Presets / Batch / Voices / Diag) plus 3 showcase roles for this repository (PhrasePad, Teleprompter, ScriptMaker).
- Every form is a complete `.lfm` design file paired with a `.pas` unit holding only event handlers and business logic; `.lfm` and `.pas` are text-edited, then compiled, run, screenshotted and refined without an IDE designer and without batch-creating standard controls at runtime.
- Body text is >= 12pt; each window states brand, purpose and click path at the top; user-visible paths show file names only.
- Sources and Lazarus projects live under `demos\pascal\_<id>_...\`; executables are built into `demos\pascal\Binary\`. Each supports `--auto` (writes `_result.json` / `_run.log`) and `--shot` (`_screen.png`).

- **`_1625_ZTTS_Spark-TTS_Studio`** — Podcast Desk / 播客录制台: Single-sentence voice workbench Click path: edit text -> pick voice/speed -> [Synthesize & Play] -> [Play] / [Open Folder]. Auto: --auto synthesizes the first sample and writes result/log/screenshot.
- **`_1626_ZTTS_Spark-TTS_Presets`** — Episode Cards / 节目片头卡: Scene preset deck Click path: pick preset -> edit copy -> pick voice/speed -> [Generate Local Dub] -> [Play Last] / [Open Folder]. Auto: --auto loads the first scene and generates it.
- **`_1627_ZTTS_Spark-TTS_Batch`** — Episode Queue / 播单批量台: Batch reading queue Click path: one line per item -> pick voice/speed -> [Start Batch Synthesis] -> queue/log -> [Play Last] / [Open Folder]. Auto: --auto runs the built-in queue.
- **`_1628_ZTTS_Spark-TTS_Voices`** — Host Booth / 主持人工位: Voice audition room Click path: pick voice -> edit audition sample -> [Preview Selected Voice] -> [Play Last] / [Open Folder]. Auto: --auto auditions the default voice.
- **`_1629_ZTTS_Spark-TTS_Diag`** — Studio Health / 播客体检台: Engine health station Click path: [Run All Checks] -> inspect PASS/FAIL and service info -> optional [Ping]. Auto: --auto runs all 8 checks and screenshots the report.
- **`_1655_ZTTS_Spark-TTS_PhrasePad`** — Podcast Phraseboard / 节目口播板: Phrase palette Click path: click phrase tiles -> edit paragraph -> pick voice/speed -> [Synthesize Paragraph] -> play. Auto: --auto joins two phrases and synthesizes them.
- **`_1656_ZTTS_Spark-TTS_Teleprompter`** — Podcast Prompter / 播客提词器: Cue prompter Click path: edit the large prompt -> pick voice/speed -> [Cue & Synthesize] -> [Play Result]. Auto: --auto loads the sample cue and synthesizes it.
- **`_1657_ZTTS_Spark-TTS_ScriptMaker`** — Episode Script Maker / 节目稿工坊: Script builder Click path: fill four fields -> [Build Script] -> review/edit preview -> [Synthesize Script] -> play. Auto: --auto fills the sample fields and synthesizes the script.

### Run examples

```powershell
$env:TTS_LAB_ROOT = '<data-root>'
$env:TTS_LF_PYTHON = '<Python>\python.exe'
.\demos\pascal\Binary\_1625_ZTTS_Spark-TTS_Studio.exe --auto --shot
.\demos\pascal\Binary\_1626_ZTTS_Spark-TTS_Presets.exe --auto --shot
.\demos\pascal\Binary\_1627_ZTTS_Spark-TTS_Batch.exe --auto --shot
.\demos\pascal\Binary\_1628_ZTTS_Spark-TTS_Voices.exe --auto --shot
.\demos\pascal\Binary\_1629_ZTTS_Spark-TTS_Diag.exe --auto --shot
.\demos\pascal\Binary\_1655_ZTTS_Spark-TTS_PhrasePad.exe --auto --shot
.\demos\pascal\Binary\_1656_ZTTS_Spark-TTS_Teleprompter.exe --auto --shot
.\demos\pascal\Binary\_1657_ZTTS_Spark-TTS_ScriptMaker.exe --auto --shot
```

### Build

```powershell
pmmake demos\pascal\pmmake.pms --mode=Release
# or one project:
lazbuild.exe demos\pascal\_1625_ZTTS_Spark-TTS_Studio\_1625_ZTTS_Spark-TTS_Studio.lpi
```

Requires Lazarus 4.8 / FPC 3.2.2, the Z core Pascal units and the LingoFuse Pascal bindings (see `clients\pascal`).
