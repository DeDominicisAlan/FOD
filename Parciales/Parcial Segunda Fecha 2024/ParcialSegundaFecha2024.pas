{

   
}


program parcial;
const
	valorAlto = '9999';
type

	str4=string[4];
	str20=string[20];

	registroMaestro = record
		cod:str4;
		nom:str20;
		cant:integer;
	end;
	
	registroDetalle = record
		cod:str4;
		cant:integer;
	end;
	
	maestro = file of registroMaestro;
	detalle = file of registroDetalle;
	VecDet=array[1..30]of detalle;
	vecReg=array[1..30] of registroDetalle;
	
	procedure leerD(var d:detalle;var r:registroDetalle);
	begin
		if not eof(d)then
			read(d, r)
		else
			r.cod := valorAlto;
	end;
	
	procedure minimo(var vd:vecdet;var vr:vecreg;var min:registroDetalle);
	var
		i,p:integer;
	begin
		p:=-1;
		min.cod:=valorAlto;
		
		for i:=1 to 30 do
		begin
			if(vr[i].cod < min.cod)then
			begin
				min:=vr[i];
				p:=i;
			end;
		end;
		
		if(p <> -1)then
			leerD(vd[p], vr[p]);
	end;

	procedure leerM(var m:maestro;var r:registroMaestro);
	begin
		if not eof(m)then
			read(m, r)
		else
			r.cod := valorAlto;
	end;

	procedure actualizarMaestro(var m:maestro; var vd:vecdet; var vr:vecreg);
	var
		min:registroDetalle;
		act:registroMaestro;
	begin
		reset(m);
		minimo(vd,vr,min);
		leerM(m,act);
		while (act.cod <> valorAlto)do
		begin
			
			while(min.cod = act.cod)do
			begin
				act.cant := act.cant + min.cant;
				minimo(vd,vr,min);
			end;
			
			if(act.cant > 15)then
				writeln(act.cod,' ',act.nom,' ',act.cant);
				
			seek(m, filepos(m)-1);
			write(m, act);
			leerM(m, act);
			
		end;
		close(m);
	end;

var m:maestro;
vd:vecdet; vr:vecreg;
i:integer; nom,nom2,s:string;
BEGIN
	write('Ingresa nombre del archivo maestro: ');
	readln(nom);
	assign(m, nom + '.dat');
	
	write('Ingresa nombre de los archivos detalle: ');
	readln(nom2);
	for i:= 1 to 30 do
	begin
		str(i, s);
		assign(vd[i], nom2 + s+'.dat');
		reset(vd[i]);
		leerD(vd[i], vr[i]);
	end;
	
	actualizarMaestro(m, vd,vr);
	
	for i:=1 to 30 do
		close(vd[i]);
END.

