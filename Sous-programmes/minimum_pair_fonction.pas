program minimum_pair;
  var
  A,B,C,D,min1,min2,min:integer;
  Pr:boolean;
  function minimum(nb1,nb2:integer):integer;
  var
  minnb:integer;
  begin
  	if (nb1<nb2)then
  	  minnb:=nb1
  	else
  	  minnb:=nb2;
  end;
  function pair(nb:integer):boolean;
  begin
  	if (nb mod 2 =0)then
  	 pair:=true
  	else
  	 pair:=false;
  end; 
  begin
  	writeln('Donnez 4 entiers');
  	readln(A,B,C,D);
  	min1:=minimum(A,B);
  	min2:=minimum(C,D);
  	min:=minimum(min1,min2);
  	Pr:=pair(min);
  	if (Pr=true)then
  	 writeln( min , ' est pair')
  	else
  	  writeln(min , ' est impair');
end.