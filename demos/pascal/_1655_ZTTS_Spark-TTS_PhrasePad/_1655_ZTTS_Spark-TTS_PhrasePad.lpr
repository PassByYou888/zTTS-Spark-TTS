program _1655_ZTTS_SparkTTS_PhrasePad;
{ _1655_ZTTS_SparkTTS_PhrasePad - zTTS-Spark-TTS PhrasePad (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSPhrasePad.Form;
{$R *.res}

var
  ZTTSPhrasePadForm: TZTTSPhrasePadForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'Spark Podcast Lab - Podcast Phraseboard';
  Application.CreateForm(TZTTSPhrasePadForm, ZTTSPhrasePadForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.