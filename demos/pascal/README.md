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

## Lazarus GUI demos (5)
Besides the CLI self-test, this repository ships five standalone Lazarus / FPC (LCL) desktop GUI demos following the standard Z Windows UI process:
- Every form is a real `.lfm` design file paired with a `.pas` unit that contains only event handlers and business logic; standard LCL controls are never batch-created in code.
- Body text is >= 12pt and each window states its purpose and click path at the top.
- All five programs share `demos\pascal\common\TTSGui.Core.pas` (service manager / synthesis wrapper) and talk to the single `spark-tts` engine through the same LingoFuse `ipc:tts` protocol.
- Sources and Lazarus projects live under `demos\pascal\_<id>_...\`; executables are built into `demos\pascal\Binary\` and need the four LingoFuse native DLLs beside them.
- Each program supports `--auto` (run automatically and write `_result.json` / `_run.log`) and `--shot` (capture the window to `_screen.png` in the project folder).

- **1625 `_1625_ZTTS_Spark-TTS_Studio`** — Purpose: Single-sentence voice workbench: type text, choose a voice, drag the speed slider, then synthesize, play the WAV, or open the output folder. Click path: type/keep sample text -> pick voice and speed -> [Synthesize & Play] -> [Play] / [Open Folder] Auto mode: synthesizes the sample text through the same flow and writes result, log and screenshot
- **1626 `_1626_ZTTS_Spark-TTS_Presets`** — Purpose: Six built-in dubbing scenes (Product Launch, Tech News, Bedtime Story, Short Video Hook, Customer Greeting, Teaching Snippet); switching a scene fills editable copy and generates in one click. Click path: pick a scene on the left -> pick voice and speed -> edit copy on the right -> [Generate Local Dub] -> [Play Last Result] / [Open Output Folder] Auto mode: selects the first preset and generates it
- **1627 `_1627_ZTTS_Spark-TTS_Batch`** — Purpose: Multi-line batch synthesis: each line becomes its own WAV; queue and log update live on the right. Click path: one line per item on the left -> pick voice and speed -> [Start Batch Synthesis] -> watch queue/log -> [Play Last] / [Open Output Folder] Auto mode: runs the built-in sample queue
- **1628 `_1628_ZTTS_Spark-TTS_Voices`** — Purpose: Lists all voices exposed by the engine (default marked) and previews each voice with details. Click path: pick a voice on the left -> edit sample text on the right -> [Preview Selected Voice] -> [Play Last Preview] / [Open Output Folder] Auto mode: previews the default voice once
- **1629 `_1629_ZTTS_Spark-TTS_Diag`** — Purpose: Eight end-to-end checks against the repository LingoFuse service (service_ready, client_connect, ping, tts_info, engine_present, list_voices, synth_roundtrip, engine_ready). Click path: [Run All Checks] -> review PASS/FAIL on the left -> service info on the right -> optional [Ping Service] Auto mode: runs all 8 checks and writes result, log and screenshot

### Run examples

```powershell
$env:TTS_LAB_ROOT = '<data-root>'
$env:TTS_LF_PYTHON = '<Python>\python.exe'
.\demos\pascal\Binary\_1625_ZTTS_Spark-TTS_Studio.exe --auto --shot
.\demos\pascal\Binary\_1626_ZTTS_Spark-TTS_Presets.exe --auto --shot
.\demos\pascal\Binary\_1627_ZTTS_Spark-TTS_Batch.exe --auto --shot
.\demos\pascal\Binary\_1628_ZTTS_Spark-TTS_Voices.exe --auto --shot
.\demos\pascal\Binary\_1629_ZTTS_Spark-TTS_Diag.exe --auto --shot
```

### Build

```powershell
pmmake demos\pascal\pmmake.pms --mode=Release
# or one project:
lazbuild.exe demos\pascal\_1625_ZTTS_Spark-TTS_Studio\_1625_ZTTS_Spark-TTS_Studio.lpi
```

Requires Lazarus 4.8 / FPC 3.2.2, the Z core Pascal units and the LingoFuse Pascal bindings (see `clients\pascal`).

