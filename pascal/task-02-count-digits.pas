program CountDigits;

var
  Number: Int64;
  DigitCount: Integer;

begin
  ReadLn(Number);
  DigitCount := 0;
  repeat
    Number := Number div 10;
    Inc(DigitCount);
  until Number = 0;
  WriteLn(DigitCount);
end.
