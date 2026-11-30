program QuestionAnswer;

uses
  Vcl.Forms,
  QuestionAnswerForm in 'QuestionAnswerForm.pas' {Form1};

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
