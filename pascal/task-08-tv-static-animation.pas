uses
  GraphABC, Crt;

var
  I, X, Y, X2, Y2, X3, Y3: Integer;

begin
  SetWindowSize(500, 500);
  LockDrawing;
  HideCursor;

  repeat
    ClearWindow;
    SetPenWidth(1);
    SetBrushColor(clBlack);
    Circle(250, 200, 20);

    SetBrushColor(clBrown);
    Rectangle(100, 200, 400, 400);
    SetBrushColor(clWhite);
    RoundRect(110, 210, 350, 390, 40, 40);
    for I := 1 to 10000 do
      PutPixel(Random(235) + 112, Random(171) + 215, clBlack);

    SetBrushColor(clBlack);
    for I := 1 to 5 do
      Circle(375, 210 + (I * 25), 10);
    Circle(375, 370, 15);
    SetBrushColor(clWhite);
    Rectangle(372, 360, 378, 380);

    SetPenWidth(5);
    X := 250;
    Y := 197;
    X2 := X - 40 - Random(10);
    Y2 := Y - 150 - Random(10);
    X3 := X + 40 + Random(10);
    Y3 := Y - 150 - Random(10);
    Line(X, Y, X2, Y2);
    Line(X, Y, X3, Y3);
    Circle(X2, Y2, 10);
    Circle(X3, Y3, 10);

    Sleep(2);
    Redraw;
  until KeyPressed;
end.
