program FindMinimizers;

{ Finds all global minimizers of x^3 - 3*x + 1 on [-2, 2]. }
const
  Candidates: array[1..4] of Integer = (-2, -1, 1, 2);

var
  Index, Minimum: Integer;

function Evaluate(X: Integer): Integer;
begin
  Evaluate := X * X * X - 3 * X + 1;
end;

begin
  { Check both endpoints and the two roots of the derivative. }
  Minimum := Evaluate(Candidates[1]);
  for Index := 2 to High(Candidates) do
    if Evaluate(Candidates[Index]) < Minimum then
      Minimum := Evaluate(Candidates[Index]);

  for Index := 1 to High(Candidates) do
    if Evaluate(Candidates[Index]) = Minimum then
      WriteLn('Minimum at x = ', Candidates[Index]);
end.
