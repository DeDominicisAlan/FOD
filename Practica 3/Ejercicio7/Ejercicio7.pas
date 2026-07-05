program Ejercicio7;
type

	str20=string[20];

	distribucion=record
		nombre:str20;
		anio:integer;
		version:integer;
		cant:integer;
		des:str20;
	end;
	
	archivo = file of distribucion;
	
	procedure leerDistribucion(var d:distribucion);
	begin
		write('Ingresa el nombre: ');
		readln(d.nombre);
		write('Ingresa el año de lanzamiento: ');
		readln(d.anio);
		write('Ingresa la version: ');
		readln(d.version);
		write('Ingresa la cantidad de desarrolladores: ');
		readln(d.cant);
		write('Ingresa la descripcion: ');
		readln(d.des);
	end;
	
	function buscar(var arc:archivo; nom:str20):integer;
	var
			 d:distribucion;
	begin
		buscar:=-1;
		reset(arc);
		while(not eof(arc))and(buscar = -1)do
		begin
			read(arc, d);
			if(d.nombre = nom)then
				buscar:=filepos(arc)-1;
		end;
		close(arc);
	end;
	
	procedure alta(var arc:archivo);
	var
		pos:integer;
		pri,d:distribucion;
	begin
		leerDistribucion(d);
		pos:=buscar(arc, d.nombre);
		
		if(pos = -1)then //No lo encontre
		begin
		reset(arc);
		read(arc, pri);
		if(pri.cant = 0)then
		begin
			seek(arc, filesize(arc));
			write(arc, d);
		end else
		begin
			seek(arc, pri.cant * -1);
			read(arc, pri);
			seek(arc, filepos(arc)-1);
			write(arc, d);
			seek(arc, 0);
			write(arc, pri);
		end;
		close(arc);
		end else writeln('Ya existe la distribucion.');
		
	end;
	
	procedure baja(var arc:archivo);
	var
		aux,pri:distribucion;
		pos:integer;
		nom:str20;
	begin
		write('Ingresa el nombre a buscar: ');
		readln(nom);
		pos:=buscar(arc,nom);
		if(pos <> -1)then
		begin
			reset(arc);
			read(arc, pri);
			seek(arc, pos);
			read(arc, aux);
			seek(arc, pos);
			write(arc, pri);
			seek(arc, 0);
			aux.nombre:= '-'+aux.nombre;
			aux.cant := aux.cant * -1;
			write(arc, aux);
			close(arc);
		end else writeln('El nombre ingresado no existe.');
	end;
	
	procedure imprimir(var arc:archivo);
	var
		aux:distribucion;
	begin
		reset(arc);
		writeln('Imprimir archivos: ');
		while not eof(arc)do
		begin
			read(arc, aux);
			writeln(aux.nombre,' ',aux.cant);
		end;
		close(arc);
	end;
	
var 
arc:archivo;
 n:integer;
BEGIN
	assign(arc,'Archivo.dat');
	{rewrite(arc);
	d.nombre := '';
	d.cant:=0;
	write(arc, d);
	close(arc);}
	write('Ingresa una opcion: ');
	readln(n);
	while(n <>0 )do
	begin
	case n of
		1:alta(arc);
		2:baja(arc);
		3:imprimir(arc);
	end;
	write('Ingresa una opcion: ');
	readln(n);
	end;
END.

