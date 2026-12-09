program magasin;
const
N=3;
M=4;
type
chaussure=record
     code:integer;
     design:string[30];
     Pt:array[1..2,1..M]of integer;
 end;
 var
 Mag:array[1..N]of chaussure;
 I,J,quantity:integer;
 trouve:boolean;
 begin
 	writeln('Donnez les informations des differents models de chaussures');
 	for I:=1 to N do
 begin
 	 with Mag[I] do
 	  begin
 	     writeln('code chaussure');
 	     readln(code);
 	     writeln('designation chaussure');
 	     readln(design);
 	     writeln('pointures et quantites‚ chaussure');
 	     for J:= 1 to M do 
 	     begin
 	         writeln('pointure chaussure:' , J);
 		     readln(Pt[1,J]);
 	         writeln('quantite‚ chaussure:' , J);
 		     readln(Pt[2,J]);
 	       end;
       end;
  end;  
    quantity:=0;
 	writeln('Code des models ayant la pointure 38 est:' );
 	for I:=1 to N do 
 begin
        trouve:=false;
         J:=1;
 		 while(J<=M) and ( trouve=False) do 
 	     if (Mag[I].Pt[1,J] =38) then
 	        begin
 		     writeln(Mag[I].code);
 			  trouve:=true;
 			  quantity:=quantity+Mag[I].Pt[2,J];
              end
              else
                 J:=J+1;
            end; 
    writeln('La quantite totale de chaussures de pointure 38 est:' , quantity);
    writeln('Les codes et les pointures des models de chaussures concernes par la remise de 50% sont :');
    for I:= 1 to N do 
    begin
       for J:= 1 to M do 
        if (Mag[I].Pt[2,J]<5) and (Mag[I].Pt[2,J] >0)then
         begin
             write('code:' , Mag[I].code, '  ');
         	 writeln('pointure:' , Mag[I].Pt[1,J]);
         end;               
  end;
end.
