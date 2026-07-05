program ejercicio1;
type

	archivo_enteros = file of integer;

procedure lectura(var enteros: archivo_enteros);
var
	dato:integer;
begin

	write('Ingresa un numero: ');
	readln(dato);
	while(dato <> 3000)do
	begin
		write(enteros, dato);
		write('Ingresa un numero: ');
		readln(dato);
	end;
end;

procedure imprimir(var enteros: archivo_enteros);
var
	dato:integer;
begin
	reset(enteros);
	while not eof(enteros)do
	begin
		read(enteros, dato);
		writeln(dato);
	end;
	close(enteros);
end;

var enteros:archivo_enteros;
nombre:String[12];
BEGIN	
	write('Ingresa nombre del archivo: ');
	readln(nombre);
	assign(enteros, nombre);
	rewrite(enteros);
	lectura(enteros);
	close(enteros);
	writeln('Impresion de datos');
	imprimir(enteros);
END.

