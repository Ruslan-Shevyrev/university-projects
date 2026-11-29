program SelectNeuronFunctions;

const
  NeuronCount = 3;
  FunctionNames: array[1..4] of string = ('x', 'x*x', 'x*x*x', '1-x');

var
  Inputs: array[1..NeuronCount] of Real;
  Selected: array[1..NeuronCount] of Integer;
  Target, Sum, BestError, CandidateSum, CandidateError: Real;
  Neuron, Candidate: Integer;

function Evaluate(FunctionIndex: Integer; X: Real): Real;
begin
  case FunctionIndex of
    2: Evaluate := Sqr(X);
    3: Evaluate := X * X * X;
    4: Evaluate := 1 - X;
  else
    Evaluate := X;
  end;
end;

begin
  Sum := 0;
  for Neuron := 1 to NeuronCount do
  begin
    ReadLn(Inputs[Neuron]);
    Selected[Neuron] := 1;
    Sum := Sum + Inputs[Neuron];
  end;
  ReadLn(Target);
  BestError := Abs(Sum - Target);

  for Neuron := 1 to NeuronCount do
    for Candidate := 2 to 4 do
    begin
      CandidateSum := Sum - Evaluate(Selected[Neuron], Inputs[Neuron]) +
        Evaluate(Candidate, Inputs[Neuron]);
      CandidateError := Abs(CandidateSum - Target);
      if CandidateError < BestError then
      begin
        Selected[Neuron] := Candidate;
        BestError := CandidateError;
        Sum := CandidateSum;
      end;
    end;

  for Neuron := 1 to NeuronCount do
    WriteLn(Neuron, ' neyron = ', FunctionNames[Selected[Neuron]]);
end.
