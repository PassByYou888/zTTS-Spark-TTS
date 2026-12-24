# Model Repository and Download Guide

## 1. Where the models come from

Model weights are **not** in the Git repository. They are downloaded from the author's dedicated ModelScope repository:

- ModelScope repository: https://www.modelscope.cn/models/PassByYou888/tts-lf-spark-tts
- File URL template: `https://www.modelscope.cn/models/PassByYou888/tts-lf-spark-tts/resolve/master/<file path>`
- Repository total: 1 groups, 15 runtime files, about 3.7 GB
- Upstream source: https://github.com/SparkAudio/Spark-TTS ; license: CC-BY-NC-SA-4.0

## 2. Model groups in `config/models.json`

### Runtime groups (required)

- ``spark-tts` — 15 files, 3.7 GB, dest `models/spark-tts`, ModelScope `PassByYou888/tts-lf-spark-tts``

### Optional groups (not required by the default configuration)

- No optional groups are defined for this engine; `config/models.json` lists only the runtime groups above.

- Optional groups are never downloaded by the default command; add `--group <name>` to fetch one. `models.json` remains the single source of truth for their titles, file lists and SHA256 values.

`spark-tts` is the only (runtime) group: 15 files, about 3.7 GB. It contains the Qwen2.5-based `LLM/`, the `BiCodec/` tokenizer/decoder, the `wav2vec2-large-xlsr-53` front-end and the tokenizer/config files. There are no optional groups in this repository.

## 3. Files in the runtime groups

### `spark-tts` — Spark-TTS-0.5B (SparkAudio, Qwen2.5 backbone)

Group total: 15 files, 3.7 GB.

- `BiCodec/config.yaml` — 1164 bytes, SHA256 `744f4093ae2381a2eb44ea8c4a5268a8d1e581498e9bf0808c034d1b076429be`
- `BiCodec/model.safetensors` — 625518756 bytes, SHA256 `e9940cd48d4446e4340ced82d234bf5618350dd9f5db900ebe47a4fdb03867ec`
- `LLM/added_tokens.json` — 508522 bytes, SHA256 `3b2b3e1c3fd4e50a340e85e9b76c26ebc2bab0bf72f4c5bb88d085e3929930ac`
- `LLM/config.json` — 658 bytes, SHA256 `a08401458b097cceb08bc40b26ec799b685ca44cebc7fa71c56721b6634e4ae8`
- `LLM/merges.txt` — 1671853 bytes, SHA256 `8831e4f1a044471340f7c0a83d7bd71306a5b867e95fd870f74d0c5308a904d5`
- `LLM/model.safetensors` — 2026568968 bytes, SHA256 `54825baf0a2f6076eb3c78fa1d22a95aee225f59070a8b295f8169db860eb109`
- `LLM/special_tokens_map.json` — 613 bytes, SHA256 `76862e765266b85aa9459767e33cbaf13970f327a0e88d1c65846c2ddd3a1ecd`
- `LLM/tokenizer.json` — 14129172 bytes, SHA256 `9c8b057d6ca205a429cc3428b9fc815f0d6ee1d53106dd5e5b129ef9db2ff057`
- `LLM/tokenizer_config.json` — 2579652 bytes, SHA256 `d4b4dff03ac7e25aa2873a429b80bf255b27a1aec2e6a9879bbbed113dbb7cf8`
- `LLM/vocab.json` — 2776833 bytes, SHA256 `ca10d7e9fb3ed18575dd1e277a2579c16d108e32f27439684afa0e10b1440910`
- `config.yaml` — 169 bytes, SHA256 `49a07abffcdfb5358e91eda83b1f4f8068f54b0a4e1ef1ef6ac22d9a312a7ae3`
- `wav2vec2-large-xlsr-53/README.md` — 2288 bytes, SHA256 `ed9a3f408a32dfaac3507d493373ae0077c151f69b6c2184c13071b3dabbea17`
- `wav2vec2-large-xlsr-53/config.json` — 1768 bytes, SHA256 `48576e4a1b0f02c7770f57e236747169459db9a8b9a529bbd7a58bbbf52c45b5`
- `wav2vec2-large-xlsr-53/preprocessor_config.json` — 212 bytes, SHA256 `a2254a5b58f72cd4de3632f8eee64f3f098b7c1402128d2f419e7d00ae13e335`
- `wav2vec2-large-xlsr-53/pytorch_model.bin` — 1269737156 bytes, SHA256 `314340227371a608f71adcd5f0de5933824fe77e55822aa4b24dba9c1c364dcb`


## 4. Download and verify

```powershell
$env:TTS_LAB_ROOT = (Join-Path (Get-Location) 'data')

# Download all groups listed in config/models.json
python scripts\download_models.py --hash

# Check local completeness only (size + SHA256)
python scripts\download_models.py --check --hash

# Only the runtime groups, or one group
python scripts\download_models.py --hash --runtime-only
python scripts\download_models.py --hash --group spark-tts
```

- Files are written as `<name>.part` and renamed after the size check; interrupted downloads resume when the server supports Range.
- `--hash` verifies SHA256 and removes/re-downloads abnormal files.
- Point an existing data root: `python scripts\download_models.py --dest <data-root> --check --hash`.

## 5. How the service references the models

Engine `spark-tts` in `config/service.json`:

```json
{
  "engines": {
    "spark-tts": {
      "title": "Spark-TTS-0.5B (SparkAudio, Qwen2.5 backbone)",
      "upstream": "https://github.com/SparkAudio/Spark-TTS",
      "license": "CC-BY-NC-SA-4.0",
      "adapter": "sparktts",
      "enabled": true,
      "python": "${TTS_LAB_ROOT}/envs/sparktts/Scripts/python.exe",
      "repo_dir": "${TTS_LAB_ROOT}/repos/Spark-TTS",
      "model_dir": "${TTS_LAB_ROOT}/models/spark-tts",
      "required_files": [
        "LLM/model.safetensors",
        "BiCodec/model.safetensors",
        "wav2vec2-large-xlsr-53/pytorch_model.bin"
      ],
      "languages": [
        "zh",
        "en"
      ],
      "notes": "Standalone deployment passed service selftest and LingoFuse integration test (2026-12-22)",
      "device": "cuda",
      "default_voice": "female",
      "voices": [
        {
          "id": "female",
          "name": "Female"
        },
        {
          "id": "male",
          "name": "Male"
        }
      ],
      "call_timeout_s": 600
    }
  }
}
```

If you move the models, update `TTS_LAB_ROOT` (or those paths) and run `python -X utf8 tts_lf_service.py --engines` to confirm `model_ok=true`.

## 6. Licenses

- `engines/Spark-TTS/` source: upstream repository license file kept as `LICENSES/Spark-TTS-Apache-2.0.txt`.
- Weights in the `spark-tts` group: **CC-BY-NC-SA-4.0 — NON-COMMERCIAL ONLY, ShareAlike** (SparkAudio/Spark-TTS). Commercial use needs separate permission from SparkAudio.
