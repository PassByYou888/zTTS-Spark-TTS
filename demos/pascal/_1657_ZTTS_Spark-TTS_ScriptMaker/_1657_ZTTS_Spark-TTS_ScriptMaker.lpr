program _1657_ZTTS_SparkTTS_ScriptMaker;
{ _1657_ZTTS_SparkTTS_ScriptMaker - zTTS-Spark-TTS ScriptMaker (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSScriptMaker.Form;
{$R *.res}

var
  ZTTSScriptMakerForm: TZTTSScriptMakerForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'Spark Podcast Lab - Episode Script Maker';
  Application.CreateForm(TZTTSScriptMakerForm, ZTTSScriptMakerForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.