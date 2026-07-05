program Ejercicio5;
type

	str20=string[20];

	prenda=record
		cod:integer;
		des:str20;
		colores:str20;
		tipo:str20;
		stock:integer;
		precio:real;
	end;
		
	maestro = file of prenda;
	
	detalle = file of integer;
	
	procedure llenarMaestro(m);
	llenarDetalle(d);
	
	procedure leer(var m:maestro; var dato:prenda);
	begin
		if(not eof(m))then
			read(m, dato)
		else
			dato.cod := -1;
	end;
	
	procedure efectuarBajas(var m:maestro;var d:detalle);
	var
		p:prenda;
		cod:integer;
	begin
		reset(M); reset(d);
		while(not eof(d))do
		begin
			seek(m, 0);
			read(d, cod); leer(m, p);
			
			while(p.cod <> cod)do
				leer(m, p);
				
			if(p.cod <> -1)then
			begin
				p.stock := p.stock * -1;
				seek(M, filepos(m)-1);
				write(m, p);
			end;
				
		end;
		close(m); close(d);
	end;
	
	procedure traspasarArchivo(var m:maestro);
	var
		reg:prenda;
		aux:maestro;
	begin
		assign(aux, 'maestro_aux.dat');
		reset(m); rewrite(aux);
		while(not eof(m))do
		begin
			read(m, reg);
			if(reg.stock >= 0)then
				write(aux, reg);
		end;
		close(m); close(aux);
		rename(m, 'maestro_old.dat');
		rename(aux, 'maestro.dat');
	end;
	

var 
	m:maestro;
	d:detalle;
BEGIN
	assign(m, 'maestro.dat');
	assign(d, 'detalle.dat');
	llenarMaestro(m);
	llenarDetalle(d);
	efectuarBajas(m,d);
	traspasarArchivo(m);
END.

