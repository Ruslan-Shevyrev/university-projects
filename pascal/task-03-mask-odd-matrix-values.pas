program RandomArray;

const
  MatrixSize = 10;

var
  Numbers: array[1..MatrixSize, 1..MatrixSize] of Integer;
  Row, Col: Integer;

begin
  Randomize;
  for Row := 1 to MatrixSize do
    for Col := 1 to MatrixSize do
      Numbers[Row, Col] := Random(10);

  for Row := 1 to MatrixSize do
  begin
    for Col := 1 to MatrixSize do
      if Numbers[Row, Col] mod 2 = 0 then
        Write(Numbers[Row, Col], ' ')
      else
        Write('0 ');
    WriteLn;
  end;
  WriteLn;

  for Row := 1 to MatrixSize do
  begin
    for Col := 1 to MatrixSize do
      Write(Numbers[Row, Col], ' ');
    WriteLn;
  end;
end.
