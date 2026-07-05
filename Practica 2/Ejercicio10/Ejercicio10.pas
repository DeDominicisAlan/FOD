program Ejercicio10;
const valorAlto = '9999';
type
	str4=string[4];
	
	provincia=record
		codigo:str4;
		cod_localidad:str4;
		mesa:integer;
		votos:integer;
	end;
	
	maestro = file of provincia;

procedure llenarMaestro(var m:maestro);

	procedure leerProvincia(var p:provincia);
	begin
		write('Ingresa codigo de provincia: ');
		readln(p.codigo);
		if(p.codigo <> valorAlto)then
		begin
			write('Ingresa codigo de localidad: ');
			readln(p.cod_localidad);
			p.mesa := Random(10)+1;
			p.votos := Random(100);
			writeln(p.mesa,' ',p.votos);
		end;
	end;

var
	p:provincia;
begin
	rewrite(m);
	leerProvincia(p);
	while(p.codigo <> valorAlto)do
	begin
		write(m, p);
		leerProvincia(p);
	end;
	close(m);
end;

procedure procesarArchivo(var m:maestro);

	procedure leer(var m:maestro;var p:provincia);
	begin
		if(not eof(m))then
			read(m,p)
		else
			p.codigo := valorAlto;
	end;

var
	totalLoc, totalProv, total: integer;
	p:provincia; 
	prov, loc:str4;
begin
	reset(m);
	leer(m,p);
	total:=0; totalProv :=0; totalLoc :=0;
	while(p.codigo <> valorAlto)do
	begin
		prov := p.codigo; 
		writeln('Codigo de provincia: ',prov);
		while(prov = p.codigo)do
		begin
			loc:=p.cod_localidad;
			while(prov = p.codigo)and(p.cod_localidad = loc)do
			begin
				total:=total+p.votos;
				totalProv:= totalProv+p.votos;
				totalLoc := totalLoc+p.votos;
				leer(m, p);
			end;
			writeln('Codigo de localidad: ', loc,' Total de votos: ',totalLoc);
			totalLoc:=0;
		end;
			writeln('Total de votos Provincia ',prov,': ',totalProv);
			totalProv:=0;
	end;
		writeln('Total de votos General: ',total);
	close(m);
end;

var m:maestro;
 n:integer;
BEGIN
	assign(m, 'Maestro.dat');
	writeln('1-Llenar Maestro, 2-Procesar archivo, 0-Cerrar programa');
	write('Ingresa una opcion: '); readln(n);
	while(n <> 0)do
	begin
		case n of
			1:LlenarMaestro(m);
			2:ProcesarArchivo(m);
		end;
		write('Ingresa una opcion: '); readln(n);
	end;
END.

