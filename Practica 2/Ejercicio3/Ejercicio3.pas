program Ejercicio3;
const
	valorAlto = '9999';
type
	
	{A partir de información sobre la alfabetización en la Argentina, se desea actualizar un archivo maestro
que contiene los siguientes datos: nombre de la provincia, cantidad de personas alfabetizadas y total de
encuestados.
Para ello, se dispone de dos archivos detalle, provenientes de distintas agencias de censo. Cada uno de
estos archivos contiene: nombre de la provincia, código de localidad, cantidad de personas alfabetizadas
y cantidad de encuestados.
Se solicita desarrollar los módulos necesarios para actualizar el archivo maestro a partir de la
información contenida en ambos archivos detalle.
Nota: Todos los archivos están ordenados por nombre de provincia. En los archivos detalle pueden
existir cero, uno o más registros por cada provincia.}
   
   str20=string[20];
   str4=string[4];
   
   regm = record
	nom:str20;
	cant_alf:integer;
	cant_enc:integer;
	end;
	
	regd=record
		nom:str20;
		cod:str4;
		cant_alf:integer;
		cant_enc:integer;
	end;
	
	detalle = file of regd;
	maestro = file of regm;
	
	procedure leer(var d:detalle; var rd:regd);
	begin
		if(not eof(d))then
			read(d, rd)
		else
			rd.nom := valorAlto;
	end;
	
	procedure minimo(var d1,d2: detalle; var rd1,rd2,min:regd);
	begin
		if(rd1.nom <= rd2.nom)then
		begin
			min := rd1;
			leer(d1, rd1)
		end else
		begin
			min:= rd2;
			leer(d2,rd2);
		end;
	end;
   
   procedure procesar(var m:maestro; var d1,d2:detalle);
   var
	 rd1,rd2,min:regd;
	 rm:regm;
   begin
	 reset(m); reset(d1); reset(d2);
	 leer(d1,rd1); leer(d2,rd2);
	 minimo(d1,d2,rd1,rd2,min);
	 while(min.nom <> valorAlto)do
	 begin
		read(m, rm);
		while(rm.nom <> min.nom)do
			read(m, rm);
		while(rm.nom = min.nom)do
		begin
			rm.cant_alf := rm.cant_alf + min.cant_alf;
			rm.cant_enc := rm.cant_enc + min.cant_enc;
			minimo(d1,d2,rd1,rd2,min);
		end;
		seek(m, filepos(m)-1);
		write(m, rm);
	 end;
   close(m); close(d1); close(d2);
   end;
   
 procedure LlenarMaestro(var m:maestro);
	
	procedure leerReg(var r:regm);
	begin
		write('Ingresa nombre: ');
		readln(r.nom);
		if(r.nom <> valorAlto)then
		begin
			r.cant_alf:=0;
			r.cant_enc:=0;
		end;
	end;
 
 var
	rm:regm;
 begin
	rewrite(m);
	leerReg(rm);
	while(rm.nom <> valorAlto)do
	begin
		write(m , rm);
		leerReg(rm);
	end;
	close(m);
 end;
 
 procedure llenarDetalle(var d:detalle);
 
	procedure leerReg(var r:regd);
	begin
	write('Ingresa nombre: ');
			readln(r.nom);
		
		if(r.nom <> valorAlto)then
		begin
			write('Ingresa codigo: ');
		readln(r.cod);
			r.cant_alf:=Random(100);;
			r.cant_enc:=r.cant_alf + Random(100);
			writeln(r.cant_alf, ' ',r.cant_enc);
		end;
	end;
 
	var
		r:regd;
	begin
		rewrite(d);
		leerReg(r);
		while( r.nom <> valorAlto)do
		begin
			write(d,r);
			leerReg(r);
		end;
		close(d);
	end;
   
   procedure imprimirMaestro(var m:maestro);
   var
	r:regm;
	begin
		reset(m);
		while(not eof(m))do
		begin
			read(m, r);
			writeln(r.nom,' ',r.cant_enc,' ',r.cant_alf);
		end;
		close(m);
	end;
   
var d1,d2:detalle;
m:maestro;
n:integer;
BEGIN
	assign(m, 'Maestro.dat');
	assign(d1, 'Detalle1.dat');
	assign(d2, 'Detalle2.dat');
	writeln('1-Llenar maestro, 2-Llenar detalle1, 3-llenar detalle2, 4-procesar, 5-imprimir maestro, 0-salir');
	write('Ingresa una opcion: ');
	readln(n);
	while( n <> 0)do
	begin
	case n of
		1:LlenarMaestro(m);
		2:llenarDetalle(d1);
		3:llenarDetalle(d2);
		4:procesar(m, d1,d2);
		5:imprimirMaestro(m);
		end;
	write('Ingresa una opcion: ');
	readln(n);
	end;
END.

