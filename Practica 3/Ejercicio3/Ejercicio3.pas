program Ejercicio3;
const
	valorAlto = 9999;
type
	
	str20=string[20];
	
	libro=record
		cod:integer;
		genero:str20;
		titulo:str20;
		autor:str20;
		cant:integer;
		precio:real;
	end;
	
	maestro = file of libro;

	procedure leerLibro(var l:libro);
	begin
	write('Ingresa el codigo del libro: ');
	readln(l.cod);
	if(l.cod <> valorAlto)then
	begin
		write('Ingresa genero del libro: ');
		readln(l.genero);
		write('Ingresa titulo del libro: ');
		readln(l.titulo);
		write('Ingresa autor del libro: ');
		readln(l.autor);
		write('Ingresa cantidad de paginas del libro: ');
		readln(l.cant);
		write('Ingresa precio del libro: ');
		readln(l.precio);
	end;
	end;

	procedure crearArchivo(var m:maestro);
	var
		l:libro;
	begin
		l.cod:=0;
		rewrite(m);
		write(m,l);
		leerLibro(l);
		while(l.cod <> valorAlto)do
		begin
			write(m, l);
			leerLibro(l);
		end;
		close(M);
	end;

	procedure darDeAltaunLibro(var m:Maestro);
	var
		l:libro;

		aux:libro;
	begin
		reset(m);
		if(not eof(m))then
		begin
			leerLibro(l);
			read(m, aux);
			if(aux.cod = 0)then
			begin
				seek(m, filesize(m));
				write(m, l);
			end else
			begin
				seek(m, aux.cod * -1);
				read(m,aux);
				seek(m, filepos(m)-1);
				write(m, l);
				seek(m, 0);
				write(m, aux);
			end;
		end;
		close(M);
	end;

	procedure modificarLibro(var m:maestro);
	var
		reg,aux:libro;
	begin
		reset(m);
		if(not eof(m))then
		begin
		leerLibro(aux);
		read(m, reg);
		read(m, reg);
		while(reg.cod <> aux.cod)and(not eof(M))do
		begin
			read(m, reg);
		end;
		if(reg.cod = aux.cod)then
		begin
			seek(m, filepos(m)-1);
			write(m, aux);
		end; end;
		close(m);
	end;
	
	procedure eliminarLibro(var m:maestro);
	var
		cod:integer;
		aux:libro;
		pri:libro;
	begin
		reset(m);
		if(not eof(m))then
		begin
		write('Ingresa el codigo a eliminar: ');
		readln(cod);
		read(m, pri);
		read(m, aux);
		while(cod <> aux.cod)and(not eof(m))do
		begin
			read(m, aux);
		end;
		if(aux.cod = cod)then
		begin
			seek(m, filepos(m)-1);
			aux.cod := filepos(M) * -1;
			write(m, pri);
			seek(m, 0);
			write(m, aux);
		end;
		end;
		close(M);
	end;
	
	procedure exportarContenido(var m:maestro);
	var
	t:text;
	aux:libro;
	begin
		assign(t, 'texto.txt');
		rewrite(t);
		reset(m);
		if(not eof(m))then
		begin
			read(m, aux);
		while(not eof(M))do
		begin
			read(m, aux);
			if(aux.cod > 0)then
				writeln(t, aux.cod,' ',aux.titulo,' ',aux.autor,' ',aux.genero,' ',aux.cant,' ',aux.precio:4:2);
		end; end;
		close(t); close(M);
	end;
	
	procedure imprimir(var m:maestro);
	var
	l:libro;
	begin
		reset(M);
		while(not eof(m))do
		begin
			read(m, l);
			writeln(l.cod);
		end;
		close(m);
	end;
	
var m:maestro;
nom:str20;
n:integer;
BEGIN
	write('Ingresa el nombre del archivo: ');
	readln(nom);
	assign(m, nom);
	write('Ingresa una opcion: '); readln(n);
	while(n <> 0)do
	begin
		case n of
			1:crearArchivo(m);
			2:darDeAltaUnLibro(m);
			3:modificarLibro(m);
			4:eliminarLibro(m);
			5:exportarContenido(m);
			6:imprimir(M);
		end;
		write('Ingresa una opcion: '); readln(n);
	end;
END.

