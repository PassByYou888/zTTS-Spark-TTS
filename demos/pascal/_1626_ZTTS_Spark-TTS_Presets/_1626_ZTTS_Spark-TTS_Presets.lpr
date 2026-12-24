program _1626_ZTTS_SparkTTS_Presets;
{ _1626_ZTTS_SparkTTS_Presets - zTTS-Spark-TTS Preset Generator (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSPresets.Form;

var
  ZTTSPresetsForm: TZTTSPresetsForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'zTTS-Spark-TTS Preset Generator';
  Application.CreateForm(TZTTSPresetsForm, ZTTSPresetsForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.