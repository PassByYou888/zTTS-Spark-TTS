program _1628_ZTTS_SparkTTS_Voices;
{ _1628_ZTTS_SparkTTS_Voices - zTTS-Spark-TTS Voice Preview (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSVoices.Form;

var
  ZTTSVoicesForm: TZTTSVoicesForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'zTTS-Spark-TTS Voice Preview';
  Application.CreateForm(TZTTSVoicesForm, ZTTSVoicesForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.