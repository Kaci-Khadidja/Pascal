program etudiant_module;
const 
N=2;
M=1;
type
 Notes=record
     Note1,Note2:real;
  end;
etudiant=record
     num:integer;
     nom:string[20];
     Nt:array[1..M] of Notes;
 end;
 var
 Et:array [1..N] of etudiant;
 nb_admis,moy,smoy,MG:real;
 I,J:integer;
 begin
 	writeln('Introduisez les informations des ‚tudiants');
 for I:=1 to N do 
 	with Et[I] do
 	begin
     writeln('num.etudiant ', I);
     readln(num);
     writeln('nom.etudiant ', I);
     readln(nom);
     writeln('notes.etudiant ' , I);
      for J:=1 to M do 
     begin 
      	  writeln('Premi‚re note du module ', J);
      	  readln(Nt[J].Note1);
      	  writeln('Deuxi‚me note du module ', J);
      	  readln(Nt[J].Note2);
      end;
  end;
  nb_admis:=0;
  for I:=1 to N do
  begin
       	  smoy:=0;
  	  for J:=1 to M do
  	     begin
  		 moy:=(Et[I].Nt[J].Note1+Et[I].Nt[J].Note2)/2;
  		 smoy:=smoy+moy;
     end;
     MG:=smoy/M;
       if (MG>10) then
       begin
          nb_admis:=nb_admis+1;
          writeln(Et[I].nom , ' est admis');
        end  
      else 
         writeln(Et[I].nom  , ' n est pas admis');
     end;    
 writeln('Le nombre d ‚tudiants admis est:' , nb_admis:0:0);
end.       