program WinApiCircleDemo;

uses
  Windows, Messages;

const
  WindowClassName = 'WinApiCircleDemo';
  GrowButtonId = 1;
  CircleCenter = 300;
  GrowthStep = 10;
  MaximumRadius = 300;

var
  CircleRadius: Integer = 100;

procedure PaintCircle(Window: HWND);
var
  Paint: TPaintStruct;
  Context: HDC;
  Brush: HBRUSH;
  Pen: HPEN;
  PreviousBrush, PreviousPen: HGDIOBJ;
  CircleColor: COLORREF;
begin
  Context := BeginPaint(Window, Paint);
  try
    if Context = 0 then
      Exit;

    CircleColor := RGB(77, 77, 255);
    Brush := CreateHatchBrush(HS_DIAGCROSS, CircleColor);
    Pen := CreatePen(PS_SOLID, 1, CircleColor);
    try
      if (Brush = 0) or (Pen = 0) then
        Exit;
      PreviousBrush := SelectObject(Context, Brush);
      PreviousPen := SelectObject(Context, Pen);
      try
        Ellipse(Context, CircleCenter - CircleRadius, CircleCenter - CircleRadius,
          CircleCenter + CircleRadius, CircleCenter + CircleRadius);
      finally
        SelectObject(Context, PreviousPen);
        SelectObject(Context, PreviousBrush);
      end;
    finally
      if Pen <> 0 then
        DeleteObject(Pen);
      if Brush <> 0 then
        DeleteObject(Brush);
    end;
  finally
    EndPaint(Window, Paint);
  end;
end;

function WindowProc(Window: HWND; MessageId: UINT; WParam: WPARAM;
  LParam: LPARAM): LRESULT; stdcall;
begin
  Result := 0;
  case MessageId of
    WM_PAINT:
      PaintCircle(Window);
    WM_COMMAND:
      if (LoWord(WParam) = GrowButtonId) and (HiWord(WParam) = BN_CLICKED)
          and (LParam <> 0) then
      begin
        if CircleRadius < MaximumRadius then
        begin
          Inc(CircleRadius, GrowthStep);
          InvalidateRect(Window, nil, False);
        end;
      end
      else
        Result := DefWindowProc(Window, MessageId, WParam, LParam);
    WM_DESTROY:
      PostQuitMessage(0);
  else
    Result := DefWindowProc(Window, MessageId, WParam, LParam);
  end;
end;

var
  WindowClass: TWndClass;
  MainWindow, GrowButton: HWND;
  QueueMessage: TMsg;
  MessageStatus: Integer;
begin
  FillChar(WindowClass, SizeOf(WindowClass), 0);
  WindowClass.style := CS_HREDRAW or CS_VREDRAW;
  WindowClass.lpfnWndProc := @WindowProc;
  WindowClass.hInstance := HInstance;
  WindowClass.hIcon := LoadIcon(0, IDI_APPLICATION);
  WindowClass.hCursor := LoadCursor(0, IDC_ARROW);
  WindowClass.hbrBackground := GetStockObject(WHITE_BRUSH);
  WindowClass.lpszClassName := WindowClassName;

  if RegisterClass(WindowClass) = 0 then
    Halt(1);
  MainWindow := CreateWindow(WindowClassName, 'WinAPI Circle Demo',
    WS_OVERLAPPEDWINDOW, 100, 100, 800, 640, 0, 0, HInstance, nil);
  if MainWindow = 0 then
    Halt(1);

  GrowButton := CreateWindow('BUTTON', '+', WS_VISIBLE or WS_CHILD or BS_PUSHBUTTON,
    100, 10, 20, 20, MainWindow, HMENU(GrowButtonId), HInstance, nil);
  if GrowButton = 0 then
  begin
    DestroyWindow(MainWindow);
    Halt(1);
  end;

  ShowWindow(MainWindow, SW_SHOW);
  UpdateWindow(MainWindow);
  repeat
    MessageStatus := Integer(GetMessage(QueueMessage, 0, 0, 0));
    if MessageStatus = -1 then
      Halt(1);
    if MessageStatus = 0 then
      Break;
    TranslateMessage(QueueMessage);
    DispatchMessage(QueueMessage);
  until False;
end.
