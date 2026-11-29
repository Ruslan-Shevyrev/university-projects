program CountDigitsGreaterThanEight;

var
  Number: Int64;
  DigitCount: Integer;

begin
  WriteLn('Введите целое число');
  ReadLn(Number);
  DigitCount := 0;
  while Number <> 0 do
  begin
    if Abs(Number mod 10) > 8 then
      Inc(DigitCount);
    Number := Number div 10;
  end;
  WriteLn('Количество цифр больше 8: ', DigitCount);
end.
