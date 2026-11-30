program ShapeDrawing;

uses
  Forms,
  ShapeDrawingForm in 'ShapeDrawingForm.pas' {DrawingForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TDrawingForm, DrawingForm);
  Application.Run;
end.
