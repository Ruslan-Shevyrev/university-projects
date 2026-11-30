program AccessTableViewer;

uses
  Forms,
  DatabaseMainForm in 'DatabaseMainForm.pas' {MainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
