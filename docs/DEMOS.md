# Demos Overview (1523)

This repository ships one Pascal CLI self-test `1523`. It synthesizes speech through LingoFuse App `TTS` (endpoint `ipc:tts`), plus eight Lazarus + FPC (LCL) desktop GUI demos in the 1600 series (5 core workbenches + 3 showcase roles); all programs exercise the shipped Pascal client units end to end through LingoFuse App `TTS` (endpoint `ipc:tts`).

## Architecture

```mermaid
flowchart LR
  P["Pascal CLI 1523 (_1523_ZTTS_Spark-TTS_CLI.exe)"] -->|"LingoFuse ipc:tts"| S["tts_lf_service.py (App TTS, ipc:tts)"]
  S --> W["worker sparktts.py"]
  W --> M["engines/Spark-TTS/ + local models"]
  M --> O["16000 Hz mono WAV + result JSON / run log"]
```

## 1. Pascal CLI demo (1523)

- Source: `demos/pascal/_1523_ZTTS_Spark-TTS_CLI/ztTTS_Spark-TTS_demo_cli.lpr`
- Executable: `demos/pascal/Binary/_1523_ZTTS_Spark-TTS_CLI.exe` (build first; the four LingoFuse DLLs must sit beside it)
- Purpose: verify the Pascal client units and the service with 10 checks; starts the service, synthesizes a WAV, validates the RIFF/WAVE header, and stops the service.
- Commands:

```powershell
$env:TTS_LAB_ROOT = '<data-root>'
$env:TTS_LF_PYTHON = '<Python310+>\python.exe'
.\demos\pascal\Binary\_1523_ZTTS_Spark-TTS_CLI.exe --auto
.\demos\pascal\Binary\_1523_ZTTS_Spark-TTS_CLI.exe --synth --engine=spark-tts --text="Hello, this is the Pascal-to-LingoFuse synthesis test for the zTTS-Spark-TTS single-backend speech service."
```

- Verified: `RESULT: 10/10 PASS`, exit 0. Exact timings are recorded in `source-data/demo/_1523_ZTTS_Spark-TTS_CLI_result.json` and `_run.log`.
- Detailed guide: `demos/pascal/README.md`.

## Evidence

The CLI evidence is the result JSON, run log and synthesized WAV under `source-data/demo/`. Each GUI demo also supports `--auto --shot`, which writes `_result.json`, `_run.log` into `demos/pascal/Binary/` and a real window screenshot `_screen.png` into its project folder. See `demos/pascal/README.md` for click paths and `demos/pascal/LEDGER.md` for ids.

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
