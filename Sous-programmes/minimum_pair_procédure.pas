program minimum_pair;
var 
A,B,C,D,min1,min2,min:integer;
Pr:boolean;
procedure minimum(nb1,nb2:integer;var minnb:integer);
begin
	 if (nb1<nb2) then
	     minnb:=nb1
	 else
	     minnb:=nb2;    
end;
procedure pair(nb:integer;var Pr:boolean);
 begin
  	 if (nb mod 2 =0) then
  	      Pr:=true
  	  else
  	      Pr:=false;
 end;
 begin
    writeln( 'Donnez 4 entiers ');
    readln(A,B,C,D);
    minimum(A,B,min1);
    minimum(C,D,min2);
    minimum(min1,min2,min);
    Pair(min,Pr);
    if (Pr=True)then
       writeln(min , ' est pair')
    else
      writeln(min, ' est impair');
end.     
