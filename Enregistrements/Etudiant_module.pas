program etudiant_module;
const 
N=2;
M=1;
type
etudiant=record
     num:integer;
     nom:string[20];
     notes:array[1..2,1..M] of real;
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
      	  writeln('note.module ' , J);
      	  readln(notes[1,J],notes[2,J]);
      end;
  end;
  nb_admis:=0;
  for I:=1 to N do
  begin
  	  smoy:=0;
  	  for J:=1 to M do
  	     begin
  		 moy:=(Et[I].notes[1,J]+Et[I].notes[2,J])/2;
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