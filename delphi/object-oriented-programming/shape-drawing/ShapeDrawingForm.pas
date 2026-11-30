unit ShapeDrawingForm;

interface

uses
  Types, Classes, Graphics, Controls, Forms, StdCtrls;

type
  TFigure = class
  private
    FHalfSize: Integer;
  protected
    function Bounds: TRect;
    function MinimumHalfSize: Integer; virtual;
  public
    constructor Create;
    procedure Grow;
    procedure Shrink;
    procedure Draw(Canvas: TCanvas); virtual; abstract;
  end;

  TDrawingForm = class(TForm)
    SquareButton: TButton;
    GrowButton: TButton;
    CircleButton: TButton;
    ShrinkButton: TButton;
    EllipseButton: TButton;
    BorderStyleComboBox: TComboBox;
    BorderLabel: TLabel;
    procedure FormDestroy(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure SquareButtonClick(Sender: TObject);
    procedure GrowButtonClick(Sender: TObject);
    procedure CircleButtonClick(Sender: TObject);
    procedure ShrinkButtonClick(Sender: TObject);
    procedure EllipseButtonClick(Sender: TObject);
    procedure BorderStyleChange(Sender: TObject);
  private
    FFigure: TFigure;
    procedure SelectFigure(AFigure: TFigure);
  end;

var
  DrawingForm: TDrawingForm;

implementation

{$R *.dfm}

type
  TSquare = class(TFigure)
    procedure Draw(Canvas: TCanvas); override;
  end;

  TCircle = class(TFigure)
    procedure Draw(Canvas: TCanvas); override;
  end;

  TEllipse = class(TFigure)
  protected
    function MinimumHalfSize: Integer; override;
  public
    procedure Draw(Canvas: TCanvas); override;
  end;

const
  FigureCenter = 250;
  ScaleStep = 5;

constructor TFigure.Create;
begin
  inherited Create;
  FHalfSize := 100;
end;

function TFigure.Bounds: TRect;
begin
  Result := Rect(FigureCenter - FHalfSize, FigureCenter - FHalfSize,
    FigureCenter + FHalfSize, FigureCenter + FHalfSize);
end;

function TFigure.MinimumHalfSize: Integer;
begin
  Result := ScaleStep;
end;

procedure TFigure.Grow;
begin
  if FHalfSize < FigureCenter then
    Inc(FHalfSize, ScaleStep);
end;

procedure TFigure.Shrink;
begin
  if FHalfSize > MinimumHalfSize then
    Dec(FHalfSize, ScaleStep);
end;

procedure TSquare.Draw(Canvas: TCanvas);
var
  R: TRect;
begin
  R := Bounds;
  Canvas.Rectangle(R.Left, R.Top, R.Right, R.Bottom);
end;

procedure TCircle.Draw(Canvas: TCanvas);
var
  R: TRect;
begin
  R := Bounds;
  Canvas.Ellipse(R.Left, R.Top, R.Right, R.Bottom);
end;

function TEllipse.MinimumHalfSize: Integer;
begin
  Result := 50 + ScaleStep;
end;

procedure TEllipse.Draw(Canvas: TCanvas);
var
  R: TRect;
begin
  R := Bounds;
  Canvas.Ellipse(R.Left + 50, R.Top, R.Right - 50, R.Bottom);
end;

procedure TDrawingForm.SelectFigure(AFigure: TFigure);
begin
  FFigure.Free;
  FFigure := AFigure;
  Invalidate;
end;

procedure TDrawingForm.FormDestroy(Sender: TObject);
begin
  FFigure.Free;
end;

procedure TDrawingForm.FormPaint(Sender: TObject);
begin
  if FFigure = nil then
    Exit;

  case BorderStyleComboBox.ItemIndex of
    1: Canvas.Pen.Style := psDot;
    2: Canvas.Pen.Style := psClear;
  else
    Canvas.Pen.Style := psSolid;
  end;
  Canvas.Brush.Style := bsSolid;
  Canvas.Brush.Color := clRed;
  FFigure.Draw(Canvas);
end;

procedure TDrawingForm.SquareButtonClick(Sender: TObject);
begin
  SelectFigure(TSquare.Create);
end;

procedure TDrawingForm.CircleButtonClick(Sender: TObject);
begin
  SelectFigure(TCircle.Create);
end;

procedure TDrawingForm.EllipseButtonClick(Sender: TObject);
begin
  SelectFigure(TEllipse.Create);
end;

procedure TDrawingForm.GrowButtonClick(Sender: TObject);
begin
  if FFigure = nil then
    Exit;
  FFigure.Grow;
  Invalidate;
end;

procedure TDrawingForm.ShrinkButtonClick(Sender: TObject);
begin
  if FFigure = nil then
    Exit;
  FFigure.Shrink;
  Invalidate;
end;

procedure TDrawingForm.BorderStyleChange(Sender: TObject);
begin
  Invalidate;
end;

end.
