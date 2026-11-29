program TrigonometricExpression;

var
  X: Real;

begin
  ReadLn(X);
  WriteLn(Sin(X) - 2 * Sqr(Cos(X)));
end.
