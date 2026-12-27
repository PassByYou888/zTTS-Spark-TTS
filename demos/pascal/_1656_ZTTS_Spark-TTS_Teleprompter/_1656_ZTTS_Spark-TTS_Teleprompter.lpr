program _1656_ZTTS_SparkTTS_Teleprompter;
{ _1656_ZTTS_SparkTTS_Teleprompter - zTTS-Spark-TTS Teleprompter (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSTeleprompter.Form;
{$R *.res}

var
  ZTTSTeleprompterForm: TZTTSTeleprompterForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'Spark Podcast Lab - Podcast Prompter';
  Application.CreateForm(TZTTSTeleprompterForm, ZTTSTeleprompterForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.