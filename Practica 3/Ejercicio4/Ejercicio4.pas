program Ejercicio4;
type

	reg_flor = record
		nombre: String[45];
		codigo: integer;
	end;
	
	tArchFlores = file of reg_flor;

	procedure leerFlor(var f:reg_flor);
		begin
			write('Ingresa codigo de flor: ');
			readln(f.codigo);
			if(f.codigo <> 0)then
			begin
				write('Ingresa nombre de la flor: ');
				readln(f.nombre);
			end;
		end;

	procedure leerArchivo(var arc:tarchflores);
	var
		f:reg_flor;
	begin
		rewrite(arc);
		f.codigo := 0;
		write(arc, f);
		leerFlor(f);
		while(f.codigo <> 0)do
		begin
			write(arc, f);
			leerFlor(f);
		end;
		close(arc);
	end;

	procedure imprimir(var arc:tarchflores);
	var
		f:reg_flor;
	begin
		reset(arc);
		while(not eof(arc))do
		begin
			read(arc, f);
			if(f.codigo > 0)then
				writeln('Codigo: ',f.codigo,' Nombre: ',f.nombre);
		end;
		close(ARC);
	end;

	procedure agregarFlor (var a: tArchFlores; f:reg_flor);
	var
		aux:reg_flor;
	begin
		reset(a);
		if(not eof(a))then
		begin
			read(a,aux);
			if(aux.codigo = 0)then
			begin
				seek(a, filesize(a));
				write(a,f);
			end else
			begin
				seek(a, aux.codigo * -1);
				read(a, aux);
				seek(a, filepos(a)-1);
				write(a, f);
				seek(a, 0);
				write(a, aux);
			end;
		end;
		close(a);
	end;

	procedure agregarFlorArc(var arc:tarchflores);
	var
		f:reg_flor;
	begin
		write('Ingresa el codigo de flor: ');
		readln(f.codigo);
		write('Ingresa el nombre de la flor: ');
		readln(f.nombre);
		agregarFlor(arc,f);
	end;

	procedure eliminarFlor (var a: tArchFlores);
	var
		pri,aux:reg_flor;
		cod:integer;
	begin
		reset(a);
		if(not eof(a))then
		begin
			write('Ingresa el codigo de flor: ');
			readln(cod);
			read(a, pri);
			aux.codigo = -1;
			while(not eof(a))and(aux.codigo <> cod)do
				read(a, aux);
			if(aux.codigo = cod)then
			begin
				seek(a, filepos(a)-1);
				aux.codigo := filepos(a) * -1;
				write(a, pri);
				seek(a, 0);
				write(a, aux);
			end;
		end;
		close(a);
	end;

var arc:tarchflores;
BEGIN
	assign(arc, 'Archivo.dat');
	leerArchivo(arc);
	agregarFlorArc(arc);
	eliminarFlor(arc);
	imprimir(arc);
END.

