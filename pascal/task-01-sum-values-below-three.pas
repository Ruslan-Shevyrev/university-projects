program ArraySum;

const
  MatrixSize = 10;

var
  Numbers: array[1..MatrixSize, 1..MatrixSize] of Integer;
  Row, Col, Sum: Integer;

begin
  Randomize;
  Sum := 0;
  for Row := 1 to MatrixSize do
  begin
    for Col := 1 to MatrixSize do
    begin
      Numbers[Row, Col] := Random(10);
      Write(Numbers[Row, Col], ' ');
      if Numbers[Row, Col] < 3 then
        Sum := Sum + Numbers[Row, Col];
    end;
    WriteLn;
  end;
  WriteLn;
  WriteLn(Sum);
end.
