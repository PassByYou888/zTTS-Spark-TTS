# Third-Party Notices

Original code and documentation in zTTS-Spark-TTS (`tts_lf_service.py`, `src/ttslf/`, `clients/pascal/TTS.*.pas`, `demos/pascal/`, `scripts/`, `docs/`) are released under Apache-2.0; see `LICENSE`. The repository was derived from the single-backend (spark-tts) runtime portion of TTS-LF 0.1.0; the Pascal demo pattern comes from the author's `TTSPascal_Demo` and was adapted to a single backend.

## 1. Third-party source included in the repository

- **Spark-TTS-0.5B (SparkAudio, Qwen2.5 backbone) upstream source `engines/Spark-TTS/` (70 files):** from https://github.com/SparkAudio/Spark-TTS , license: CC-BY-NC-SA-4.0. Vendored exactly as shipped in TTS-LF for this engine; the worker imports it from this local tree only (sys.path insert, offline HF lookups). License text: `LICENSES/Spark-TTS-Apache-2.0.txt`.
- **LingoFuse Python binding `vendor/lingofuse/`:** MIT license, Copyright (c) 2026 Lao Zhang. Unmodified Python sources so the service can call the LingoFuse native DLLs. License text: `LICENSES/lingofuse-MIT.txt`.
- **LingoFuse Pascal bindings `clients/pascal/lingofuse_import.pas`, `clients/pascal/lingofuse_helper.pas`:** same MIT license and origin.
- **Pascal client units `clients/pascal/TTS.*.pas` and demo `demos/pascal/_1523_ZTTS_Spark-TTS_CLI/ztTTS_Spark-TTS_demo_cli.lpr`:** from TTS-LF / TTSPascal_Demo (Apache-2.0, author), adapted to the single-backend spark-tts project (the multi-engine assertions were replaced by 10 single-backend checks; demo number 1523).

## 2. Binaries and models not distributed in the repository

- **LingoFuse native runtime:** `LingoFuse64.dll`, `z_ipc_64.dll`, `mimalloc64.dll`, `mimalloc-redirect.dll`; copy them with `scripts/fetch_runtime.ps1`; never committed. LingoFuse is MIT; mimalloc is MIT (https://github.com/microsoft/mimalloc).
- **Model weights:** `spark-tts` group (15 files, 3.7 GB) from https://github.com/SparkAudio/Spark-TTS (CC-BY-NC-SA-4.0), mirrored in ModelScope `PassByYou888/tts-lf-spark-tts`.
- **Default download source:** dedicated ModelScope repository `PassByYou888/tts-lf-spark-tts` (https://www.modelscope.cn/models/PassByYou888/tts-lf-spark-tts ), a collected mirror; no new copyright is claimed over third-party weights. Redistributions must keep the upstream licenses and attribution.
- **Model downloader:** `download_models.py` / `scripts/download_models.py` use only the Python standard library; `config/models.json` records byte size and SHA256 of every file.


## 3. Third-party runtime dependencies (not distributed)

- PyTorch 2.6.0 / torchaudio 2.6.0 (BSD-3-Clause, https://github.com/pytorch/pytorch ) and the packages pinned in `requirements/engine-spark-tts-py311.txt`; each stays under its own license.
- Python, Lazarus/FPC and the Z core library follow their respective upstream licenses; the complete Z core source copy is bundled in demos\pascal\zcore; this repository does not distribute the FPC compiler.

## 4. Notes

- Review the upstream spark-tts license and the model card before commercial use, redistribution, or deployment: **Non-commercial only:** Spark-TTS-0.5B weights are CC-BY-NC-SA-4.0 (NonCommercial-ShareAlike). Commercial use requires separate permission from the rights holder (SparkAudio). The upstream repository's code license file is kept in LICENSES/Spark-TTS-Apache-2.0.txt; the weights' CC-BY-NC-SA-4.0 terms govern the model files.
