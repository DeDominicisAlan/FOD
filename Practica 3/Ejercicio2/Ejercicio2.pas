{
   Definir un programa que genere un archivo con registros de longitud fija con información de
productos de un comercio. Los datos se ingresan por teclado y de cada producto se almacena:
código de producto, nombre, descripción, precio y stock disponible. Implementar un
procedimiento que, a partir del archivo de datos generado, realice la baja lógica de todos
aquellos productos cuyo stock disponible sea igual a 0.
La baja lógica debe indicarse marcando el registro con un carácter especial que se sitúa como
prefijo en algún campo de tipo string a su elección. Por ejemplo, se puede anteponer el carácter @
al nombre del producto: ‘@Arroz Gallo 1K’.

   
   
}
program Ejercicio2;
const
	valorAlto='9999';
type
	
	str20=string[20];
	str4=string[4];
	
	producto=record
		cod:str4;
		nom:str20;
		des:str20;
		precio:real;
		stock:integer;
	end;

	maestro = file of producto;

	procedure agregarDatos(var m:maestro);
	
		procedure leerProducto(var p:producto);
		begin
			write('Ingresa codigo: ');
			readln(p.cod);
			if(p.cod <> valorAlto)then
			begin
				write('Ingresa nombre: ');
				readln(p.nom);
				write('Ingresa stock: ');
				readln(p.stock);
				p.precio  := random(1000);
				p.des := 'producto';
			end;
		end;
	
	var
		p:producto;
	begin
		rewrite(M);
		leerProducto(P);
		WHILE(p.cod <> valorAlto)do
		begin
			write(m, p);
			leerProducto(p);
		end;
		close(m);
	end;

	procedure realizarbajas(var m:maestro);
	var
		p:producto;
	begin
		reset(m);
		while(not eof(m))do
		begin
			read(m,p);
			if(p.stock = 0)and(p.nom[1] <> '@')then
			begin
				p.nom := '@' + p.nom;
				seek(m, filepos(m)-1);
				write(m, p);
			end;
		end;
		close(M);
	end;

	procedure imprimir(var m:maestro);
	var
		p:producto;
	begin
		reset(M);
		while not eof(m)do
		begin
			read(m,p);
			writeln(p.nom,' ',p.cod,' ',p.stock);
		end;
		close(M);
	end;

var 
	m:maestro;
BEGIN
	assign(m, 'maestro.dat');
	//agregarDatos(m);
	realizarbajas(m);
	imprimir(m);
END.

