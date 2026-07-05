{
   Se desea gestionar la información correspondiente al consumo de yerba mate en las distintas provincias
de la Argentina.
4
Para ello, se dispone de un archivo maestro que contiene la siguiente información: código de provincia,
nombre de la provincia, cantidad de habitantes y cantidad total histórica de kilos de yerba consumidos.
Mensualmente, se reciben 16 archivos detalle con información relevada sobre el consumo de yerba mate
en distintos puntos del país. Cada archivo detalle contiene: código de provincia y cantidad de kilos de yerba
consumidos en ese relevamiento.
Un archivo detalle puede contener información correspondiente a una o varias provincias, y una misma
provincia puede aparecer cero, uno o más veces en los distintos archivos detalle.
Tanto el archivo maestro como los archivos detalle están ordenados por código de provincia.
Se solicita desarrollar un programa que actualice el archivo maestro a partir de la nueva información de
consumo.
Además, se debe informar por pantalla aquellas provincias (código y nombre) cuya cantidad total histórica
de yerba consumida supere los 10.000 kilos, indicando también el promedio de consumo por habitante.
Para este informe deben considerarse tanto las provincias actualizadas como aquellas que no hayan
recibido modificaciones.
Nota: Cada archivo debe recorrerse una única vez.
   
   
}
program Ejercicio8;
const
	valorAlto = '9999';
type
	
	str20=string[20];
	str4=string[4];
	provincia=record
		codigo:str4;
		nombre:str20;
		habitantes:integer;
		cant:integer;
	end;
	
	consumo=record
		codigo:str4;
		cant:integer;
	end;
	
	maestro = file of provincia;
	detalle = file of consumo;
	
	vecD = array[1..16]of detalle;
	vecC = array[1..16]of consumo;
	
	procedure leer(var d:detalle; var c:consumo);
	begin
		if not eof(d)then
			read(d,c)
		else
			c.codigo := valorAlto;
	end;
	
	procedure minimo(var vd:vecD; var vc:vecC; var min:consumo);
	var
		i,posmin:integer;
	begin
		posmin := -1;
		min.codigo := valorAlto;
		
		for i:=1 to 16 do
			if(min.codigo > vc[i].codigo)then
			begin
				posmin:=i;
				min:=vc[i];
			end;
		
		if(posmin <> -1)then
			leer(vd[posmin], vc[posmin]);
	end;
	
	procedure procesar (var m:maestro;var vd:vecD;var vc:vecC);
	var
		min:consumo;
		prov:provincia;
	begin
		minimo(vd,vc,min);
		while(not eof(m))do
		begin
			read(m, prov);
			if(prov.codigo = min.codigo)then
			begin
				
			while(prov.codigo = min.codigo)and(min.codigo <> valorAlto)do
			begin
				prov.cant := prov.cant + min.cant;
				minimo(vd,vc,min);
			end;
			
			seek(m, filepos(m)-1);
			write(m, prov);
			end;
				
			if(prov.cant > 10.000)then
				writeln(prov.codigo,' ',prov.nombre,' ',(prov.cant / prov.habitantes):4:2);
				
		end;
	end;
	
var
	vd:vecD; vc:vecC;
	m:maestro; n:str4;
	i:integer;

BEGIN
	assign(m, 'Maestro.dat');
	for i:= 1 to 16 do
	begin
		Str(i,n);
		assign(vd[i], 'detalle'+n+'.dat'); 
		reset(vd[i]);
		leer(vd[i],vc[i]);
	end;
	reset(m);
	
	procesar(m, vd,vc);
	
	close(m);
	for i:=1 to 16do
		close(vd[i]);
END.

