program Ejercicio7;
type

	str20=string[20];

	novela=record
		cod:integer;
		nombre: str20;
		genero: str20;
		precio: real;
	end;

	archivo_novela = file of novela;

	procedure importar(var arc:archivo_novela);
	var
		n:novela;
		texto:text;
	begin
		assign(texto, 'novelas.txt');
		reset(texto);
		rewrite(arc);
		writeln('Importando datos');
		while( not eof(texto))do
		begin
			readln(texto, n.cod, n.precio, n.genero);
			readln(texto, n.nombre);
			write(arc, n);
		end;
		close(arc);
		close(texto);
		writeln('Archivo cargado.');
	end;

	procedure ActualizarNovela(var arc: archivo_novela);
	var
		cod:integer;
		n:novela;
		encontre: boolean;
	begin
		encontre:=false;
		reset(arc);
		write('Ingresa codigo de novela: ');
		readln(cod);
		while(not eof(arc)) and (not encontre)do
		begin
			read(arc, n);
			if(n.cod = cod)then
			begin
				encontre := true;
				writeln('Novela encontrada, actualiza los datos: ');
				write('Ingresa el nuevo nombre: ');
				readln(n.nombre);
				write('Ingresa el nuevo genero: ');
				readln(n.genero);
				write('Ingresa el nuevo precio: ');
				readln(n.precio);
				seek(arc, filepos(arc)-1);
				write(arc, n);
			end;
		end;
		close(arc);
	end;

	procedure agregarNovela(var a:archivo_novela);
	var
		n:novela;
	begin	
		writeln('Agregar nueva novela');
		write('Ingresa el nombre de la novela: ');
		readln(n.nombre);
		write('Ingresa el genero: ');
		readln(n.genero);
		write('Ingresa el precio: ');
		readln(n.precio);
		write('Ingresa el codigo: ');
		readln(n.cod);
		reset(a);
		seek(a, filesize(a));
		write(a, n);
		close(a);
	end;

	procedure exportar(var arc:archivo_novela);
	var
		n:novela;
		t:text;
	begin
		reset(arc);
		assign(t, 'novelas.txt');
		rewrite(t);
		while(not eof(arc))do
		begin
			read(arc, n);
			writeln(t, n.cod,' ',n.precio:5:2,' ',n.genero);
			writeln(t, n.nombre);
		end;
		close(t);
		close(arc);
	end;

var arc:archivo_novela;
	nombre:str20;
	n:integer;
BEGIN
	write('Ingresa el nombre del archivo: ');
	readln(nombre);
	
	assign(arc, nombre + '.dat');
	
	importar(arc);
	
	writeln('1- Modificar una novela, 2- Agregar una nueva novela');
	write('Ingresa una opcion: ');
	readln(n);
	case n of
		1:ActualizarNovela(arc);
		2:AgregarNovela(arc);
	end;
	exportar(arc);
	
END.

