program TrapezoidIntegration;

const
  LeftBound = -2.0;
  RightBound = 2.0;

var
  X, NextX, Step, Integral: Real;
  StepCount: Int64;

begin
  ReadLn(Step);
  if Step <= 0 then
  begin
    WriteLn('Step must be positive.');
    Halt(1);
  end;

  X := LeftBound;
  Integral := 0;
  StepCount := 0;
  while X < RightBound do
  begin
    NextX := X + Step;
    if NextX > RightBound then
      NextX := RightBound;
    if NextX <= X then
    begin
      WriteLn('Step is too small to advance.');
      Halt(1);
    end;
    Integral := Integral + (Sin(X) + Sin(NextX)) / 2 * (NextX - X);
    X := NextX;
    Inc(StepCount);
    WriteLn('a= ', X:5:3, ' ', Integral:7:6);
  end;
  WriteLn(Integral:7:6);
  WriteLn(StepCount);
end.
