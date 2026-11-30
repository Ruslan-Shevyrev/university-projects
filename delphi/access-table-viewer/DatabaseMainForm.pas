unit DatabaseMainForm;

interface

uses
  SysUtils, Classes, Forms, Controls, Grids, DBGrids, DB, ADODB;

type
  TMainForm = class(TForm)
    ADOConnection1: TADOConnection;
    ADOQuery1: TADOQuery;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    procedure FormCreate(Sender: TObject);
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

procedure TMainForm.FormCreate(Sender: TObject);
var
  DatabasePath: string;
begin
  DatabasePath := ExtractFilePath(ParamStr(0)) + 'SampleDatabase.mdb';
  if not FileExists(DatabasePath) then
    raise Exception.CreateFmt('Database file not found: %s', [DatabasePath]);

  ADOConnection1.ConnectionString :=
    'Provider=Microsoft.Jet.OLEDB.4.0;Data Source="' + DatabasePath +
    '";Persist Security Info=False';
  ADOConnection1.Open;
  ADOQuery1.Open;
end;

end.
