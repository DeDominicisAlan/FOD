program untitled;
const 
valorAlto = 9999;
type
	
	
	
	str20=string[20];
	//código de empleado, nombre y monto de la comisión
	empleado=record
		cod:integer;
		nom:str20;
		monto:real;
	end;
	
	arcE = file of empleado;

	procedure lecturaDetalle(var d: arcE);
	
		procedure leerEmpleado(var e:empleado);
		begin
			write('Ingresa codigo de empleado: ');
			readln(e.cod);
			if(e.cod <> 0)then begin
			write('Ingresa nombre del empleado: ');
			readln(e.nom);
			write('Ingresa monto: ');
			readln(e.monto); end;
		end;
	
	var
		e:empleado;
	begin
		rewrite(d);
		leerEmpleado(e);
		while(e.cod <> 0)do
		begin
		write(d, e);
		leerEmpleado(e);
		end;
		close(d);
	end;

	procedure compactar(var m,d:arcE);
	
		procedure leer(var d:arcE;var e:empleado);
		begin
		
			if(not eof(d))then
				read(d, e)
			else
				e.cod := valorAlto;
		end;
	
	var
		e,aux:empleado;
	begin
		reset(d);
		rewrite(m);
		
		leer(d, e);
		
		while(e.cod <> valorAlto)do
		begin
			aux.cod := e.cod;
			aux.nom := e.nom;
			aux.monto :=0;
			
			while(aux.cod = e.cod)do
			begin
				aux.monto := aux.monto + e.monto;
				leer(d,e);
			end;

			write(m, aux);
		
		end; 
		
		
		close(d);
		close(m);
	end;
	
	procedure imprimir(var m:arcE);
	
	procedure leer(var d:arcE;var e:empleado);
		begin
		
			if(not eof(d))then
				read(d, e)
			else
				e.cod := valorAlto;
		end;
	
	var
		e:empleado;
	begin
		reset(m);
		leer(m, e);
		while(e.cod <> valorAlto)do
		begin
		
			writeln(e.cod,' ',e.nom,' ',e.monto:4:2);
			leer(m, e);
		
		end;
		close(m);
	end;

var 
	detalle, maestro: arcE;

BEGIN
	assign(detalle, 'detalle.dat');
	assign(maestro, 'maestro.dat');
	
	writeln('Comienzo de lectura:');
	lecturaDetalle(detalle);
	compactar(maestro, detalle);
	writeln('Archivo compactado.');
	writeln('Impresion del archivo maestro:');
	imprimir(maestro);
END.

