unit QuestionAnswerForm;

interface

uses
  System.Classes, Vcl.Controls, Vcl.ExtCtrls, Vcl.Forms, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Vopros: TEdit;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  end;

var
  Form1: TForm1;

implementation

uses
  System.SysUtils, Vcl.Imaging.jpeg;

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var
  Question: string;
begin
  Randomize;
  Question := Vopros.Text;
  { The original checks the first seven characters and accepts Latin C/c. }
  if Length(Question) >= 7 then
    if (Copy(Question, 2, 6) = 'колько') and
      ((Question[1] = 'с') or (Question[1] = 'С') or
       (Question[1] = 'c') or (Question[1] = 'C')) then
    begin
      Label2.Caption := IntToStr(Random(100));
      Exit;
    end;

  if Random(2) = 0 then
    Label2.Caption := 'Да'
  else
    Label2.Caption := 'Нет';
end;

end.
