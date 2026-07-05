program Ejercicio15;
const
	valorAlto='9999';
type
	
	str20=string[20];
	str4=string[4];
	{Código pcia, nombre provincia, código de localidad, nombre de localidad, #viviendas sin
luz, #viviendas sin gas, #viviendas de chapa, #viviendas sin agua, # viviendas sin sanitarios}
	regMae=record
		codp:str4;
		nomp:str20;
		codl:str4;
		noml:str20;
		luz:integer;
		gas:integer;
		chapa:integer;
		agua:integer;
		sanitario:integer;
	end;
	
	{: Código pcia, código localidad, #viviendas con luz, #viviendas construidas, #viviendas con
agua, #viviendas con gas, #entrega sanitarios}
	regdet=record
		codp:str4;
		codl:str4;
		luz:integer;
		vivienda:integer;
		agua:integer;
		gas:integer;
		sanitario:integer;
	end;

	maestro = file of regmae;
	detalle = file of regdet;
	vecDet = array[1..10]of detalle;
	vecReg = array[1..10] of regdet;

	procedure leer(var d:detalle;var dato:regdet);
	begin
		if not eof(d)then
			read(d, dato)
		else
			dato.codp:=valorAlto;
	end;

	procedure minimo(var v:vecdet; var r:vecreg;var min:regdet);
	var
		p,i:integer;
	begin
		min.codp:=valorAlto;
		min.codl:=valorAlto;
		p:=-1;
		
		for i:= 1 to 10 do
			if (r[i].codp < min.codp) or ((r[i].codp = min.codp)and(r[i].codl < min.codl))then
			begin
				min:=r[i];
				p:=i;
			end;
	
		if(p <> -1)then
			leer(v[p], r[p]);
	end;
	
	procedure procesarMaestro(var m:maestro; var v:vecdet;var r:vecreg);
	var
		cant:integer;
		min:regdet;
		reg:regmae;
	begin
		reset(M);
		cant:=0;
		minimo(v,r,min);
		while(not eof(m))do
		begin
			read(m, reg);
			while(reg.codp = min.codp)and(reg.codl = min.codl)do
			begin
				reg.luz := reg.luz - min.luz;
				reg.gas := reg.gas - min.gas;
				reg.agua := reg.agua - min.agua;
				reg.sanitario := reg.sanitario - min.sanitario;
				reg.chapa := reg.chapa - min.vivienda;
				minimo(v,r,min);
			end;
			
			seek(m, filepos(m)-1);
			write(m, reg);
			if(reg.chapa = 0)then
				cant:=cant+1;
			
		end;
		writeln('Cantidad de localidades sin viviendas de chapa: ',cant);
		close(m);
	end;
	
var i :integer;
n:string;
m:maestro; v:vecdet; r:vecreg;
BEGIN
	assign(m, 'Maestro.dat');
	for i:= 1 to 10 do
	begin
		Str(i, n);
		assign(v[i], 'Detalle'+n+'.dat');
		reset(v[i]);
		leer(v[i], r[i]);
	end;
	
	procesarMaestro(m, v,r);
	
	for i:=1 to 10 do
		close(v[i]);
END.

