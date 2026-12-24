# zTTS-Spark-TTS API Reference

The service identity on LingoFuse is fixed: App name `TTS`, default endpoint `ipc:tts`, protocol version 1. All APIs use LingoFuse Call with JSON object requests and responses. The Pascal side corresponds to `clients/pascal/TTS.Client.pas` and `TTS.Protocol.pas`.

## Common envelope

- Success: `{"ok":true,"data":{...}}`
- Failure: `{"ok":false,"error":{"code":"...","message":"..."}}`
- Common error codes: `UNKNOWN_ENGINE`, `TEXT_EMPTY`, `BAD_REQUEST`, `ENGINE_DISABLED`, `WORKER_FAILED`.

## tts.info

- Request: `data:{}`
- Response: `service` (`zTTS-Spark-TTS`), `version`, `protocol`, `app` (`TTS`), `default_engine` (`spark-tts`), `engines_total` (1), `engines_ready`, `uptime_s`, `synth_count`, `fail_count`, `out_dir`, `python`.

## tts.health

- Request: `data:{}`
- Response: all `tts.info` fields plus an `engines` detail list.

## tts.list_engines

- Response: `{"default":"spark-tts","engines":[{"id":"spark-tts","title":"Spark-TTS-0.5B (SparkAudio, Qwen2.5 backbone)","upstream":"https://github.com/SparkAudio/Spark-TTS","license":"CC-BY-NC-SA-4.0","languages":[...],"device":"cuda","enabled":true,"python_ok":true,"model_ok":true,"running":false,"status":"stopped|ready|...","default_voice":"female","voice_count":2,"notes":"..."}]}`.

## tts.list_voices

- Request: `data:{"engine":"spark-tts"}` (omitting `engine` selects the default engine).
- Response: `{"engine":"spark-tts","default":"female","count":2,"voices":[{"id":"female","name":"..."}, {"id":"male","name":"..."}]}`

## tts.synthesize

- Request: `data:{"text":"...","engine":"spark-tts","voice":"","speed":1.0,"out":"optional absolute WAV path"}`
- `text` must be non-empty (max 2000 chars per call by default); `engine` defaults to `spark-tts`.
- `voice`: `female` (default) or `male` controllable presets (gender/pitch/speed labels derived from `speed`), or a local WAV path for prompt-audio cloning with optional `prompt_text`.
- Response: `{"ok":true,"engine":"spark-tts","voice":"...","audio_path":"...wav","sample_rate":16000,"duration_s":...,"channels":1,"synth_s":...,"rtf":...,"file_bytes":...,"text_chars":...,"wall_ms":...}`
- Audio format: mono 16-bit PCM WAV at 16000 Hz (native sample rate).

## tts.ping / tts.bye / tts.shutdown

- `tts.ping`: liveness check.
- `tts.bye`: caller leave registration; does not stop the service.
- `tts.shutdown`: asks the service process to exit (the Pascal `--auto` demo calls it at the end).

## LingoFuse message examples

```json
{"v":1,"seq":7,"data":{"text":"Hello, this is the Pascal-to-LingoFuse synthesis test for the zTTS-Spark-TTS single-backend speech service.","engine":"spark-tts","voice":"","speed":1.0}}
```

```json
{"ok":true,"data":{"audio_path":"<data-root>/out/pascal_spark-tts_demo.wav","engine":"spark-tts","voice":"female","sample_rate":16000,"duration_s":4.2,"channels":1,"synth_s":3.1,"rtf":0.7,"file_bytes":134000,"text_chars":36,"wall_ms":3100.0}}
```

## Engine configuration (`config/service.json`)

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

`tts.list_voices` returns the two controllable-voice presets (`female`, `male`); prompt-audio cloning is selected by passing a WAV path as `voice`.
