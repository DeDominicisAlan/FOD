program ejercicio2;
type

	archivo_enteros = file of integer;

procedure ProcesoMaetro(var enteros:archivo_enteros);
var
	n,promedio, cant, cantMen:integer;
begin
	cantMen:=0;
	promedio:=0;
	cant:=0;
	reset(enteros);
	while not eof(enteros)do
	begin
		read(enteros, n);
		writeln(n);
		if(n < 15000)then
			cantMen:=cantMen+1;
		promedio:=promedio+n;
		cant:=cant+1;
	end;

	writeln('Numeros menores a 15000: ',cantMen);
	promedio:=promedio div cant;
	writeln('Promedio de numeros: ',promedio);
	close(enteros);
end;

procedure 	imprimirDatos(var enteros: archivo_enteros);
var
	n:integer;
begin

	reset(enteros);
	while not eof (enteros) do
	begin
		read(enteros, n);
		writeln(n);
	end;
	close(enteros);
end;


var enteros: archivo_enteros;
nombre:String[12];
BEGIN
	write('Ingresa nombre del archivo: ');
	readln(nombre);
	assign(enteros, nombre);
	ProcesoMaetro(enteros);

	imprimirDatos(enteros);

END.

