program GridSearchMinimum;

{ Approximates the minimum of x^4 + exp(-x) on [0, 1]. }
const
  IntervalCount = 100000;

var
  Index: Integer;
  X, Value, Minimum: Double;

function Evaluate(X: Double): Double;
begin
  Evaluate := Sqr(Sqr(X)) + Exp(-X);
end;

begin
  Minimum := Evaluate(0);
  for Index := 1 to IntervalCount do
  begin
    X := Index / IntervalCount;
    Value := Evaluate(X);
    if Value < Minimum then
      Minimum := Value;
  end;
  WriteLn(Minimum:0:3);
end.
