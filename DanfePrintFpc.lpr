program DanfePrintFpc;

{ Entry-point console para builds com Free Pascal (linha de comando, sem VCL).
  O DanfePrint.dpr (modo GUI, com o recurso .res) permanece alvo do Delphi/IDE.
  Ambos chamam o mesmo TAppBootstrap.Run. }

{$mode delphi}{$H+}
{$APPTYPE CONSOLE}

uses
  {$IFDEF MSWINDOWS}Windows,{$ENDIF}
  App.Bootstrap;

begin
  { As mensagens do CLI usam UTF-8 também no console do Windows. }
  {$IFDEF MSWINDOWS}SetConsoleOutputCP(65001);{$ENDIF}
  ExitCode := TAppBootstrap.Run;
end.
