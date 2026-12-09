program Somme_vecteur;
const
  N = 2;
  M = 3;
type
  vecteur1 = array[1..M] of integer;
  vecteur2= array[1..N] of integer;
var
  I, J, Imax, Max, S: integer;
  VS:vecteur1;
  VM:vecteur2;
    A:array[1..N,1..M] of integer;
procedure Somme(V1: Vecteur1; var S: integer);
var
  I: integer;
begin
  S := 0;
  for I := 1 to M do
    S := S + V1[I];
end;
procedure Maximum(V2: Vecteur2; var Max, Imax: integer);
var
  I: integer;
begin
  Max := V2[1];
  Imax := 1;
  for I := 2 to N do
    if VM[I] > Max then
    begin
      Max := V2[I];
      Imax := I;
    end;
end;
begin
  writeln('Veuillez entrer les elements de la matrice');
  for I := 1 to N do
  begin
    for J := 1 to M do
    begin
      writeln('Entrer A[', I, ',', J, ']');
      readln(A[I,J]);
    end;
  end;
  for I := 1 to N do
  begin
    for J := 1 to M do
      VS[J] := A[I,J];
     Somme(VS, S);
     VM[I] := S;
  end;
  Maximum(VM,Max,Imax);
  writeln('La ligne qui possede la plus grande somme est : ', Imax);
  writeln('La valeur de cette somme est:' , Max);
end.