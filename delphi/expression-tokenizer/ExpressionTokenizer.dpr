program ExpressionTokenizer;

{$APPTYPE CONSOLE}

uses
  Classes, Windows;

function IsDigit(Symbol: Char): Boolean;
begin
  Result := (Symbol >= '0') and (Symbol <= '9');
end;

function ConsumeDigits(const Expression: string; var Position: Integer): Boolean;
var
  Start: Integer;
begin
  Start := Position;
  while Position <= Length(Expression) do
  begin
    if not IsDigit(Expression[Position]) then
      Break;
    Inc(Position);
  end;
  Result := Position > Start;
end;

function Tokenize(const Expression: string; Tokens: TStrings): Boolean;
var
  Position, Start, Depth: Integer;
  NeedsOperand: Boolean;
  Symbol: Char;
begin
  Result := False;
  Position := 1;
  Depth := 0;
  NeedsOperand := True;
  while Position <= Length(Expression) do
  begin
    Symbol := Expression[Position];
    if (Symbol = ' ') or (Symbol = #9) then
    begin
      Inc(Position);
      Continue;
    end;

    if IsDigit(Symbol) then
    begin
      if not NeedsOperand then
        Exit;
      Start := Position;
      ConsumeDigits(Expression, Position);
      if Position <= Length(Expression) then
        if Expression[Position] = ',' then
        begin
          Inc(Position);
          if not ConsumeDigits(Expression, Position) then
            Exit;
        end;
      Tokens.Add(Copy(Expression, Start, Position - Start));
      NeedsOperand := False;
      Continue;
    end;

    case Symbol of
      '(':
        begin
          if not NeedsOperand then
            Exit;
          Inc(Depth);
        end;
      ')':
        begin
          if NeedsOperand or (Depth = 0) then
            Exit;
          Dec(Depth);
        end;
      '+', '-', '*', '/':
        begin
          if NeedsOperand then
            Exit;
          NeedsOperand := True;
        end;
    else
      Exit;
    end;
    Tokens.Add(Symbol);
    Inc(Position);
  end;
  Result := not NeedsOperand and (Depth = 0);
end;

var
  Expression: string;
  Tokens: TStringList;
  Index: Integer;
begin
  SetConsoleCP(1251);
  SetConsoleOutputCP(1251);
  WriteLn('Введите выражение');
  ReadLn(Expression);

  Tokens := TStringList.Create;
  try
    if not Tokenize(Expression, Tokens) then
      WriteLn('Неверное выражение')
    else
    begin
      for Index := 0 to Tokens.Count - 1 do
      begin
        if Index > 0 then
          Write(' ');
        Write(Tokens[Index]);
      end;
      WriteLn;
    end;
  finally
    Tokens.Free;
  end;
  ReadLn;
end.
