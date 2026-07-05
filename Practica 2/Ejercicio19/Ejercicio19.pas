{
   19. A partir de un siniestro ocurrido se perdieron las actas de nacimiento y fallecimientos de toda la
provincia de buenos aires de los últimos diez años. En pos de recuperar dicha información, se deberá
procesar 2 archivos por cada una de las 50 delegaciones distribuidas en la provincia, un archivo de
nacimientos y otro de fallecimientos y crear el archivo maestro reuniendo dicha información.

Los archivos detalles con nacimientos, contendrán la siguiente información: nro partida nacimiento,
nombre, apellido, dirección detallada (calle, nro, piso, depto, ciudad), matrícula del médico, nombre y
apellido de la madre, DNI madre, nombre y apellido del padre, DNI del padre.

En cambio, los 50 archivos de fallecimientos tendrán: nro partida nacimiento, DNI, nombre y apellido del
fallecido, matrícula del médico que firma el deceso, fecha y hora del deceso y lugar.
Realizar un programa que cree el archivo maestro a partir de toda la información de los archivos
detalles.

 Se debe almacenar en el maestro: nro partida nacimiento, nombre, apellido, dirección detallada
(calle, nro, piso, depto, ciudad), matrícula del médico, nombre y apellido de la madre, DNI madre,
nombre y apellido del padre, DNI del padre y si falleció, además matrícula del médico que firma el
deceso, fecha y hora del deceso y lugar. Se deberá, además, listar en un archivo de texto la información
recolectada de cada persona.

Nota: Todos los archivos están ordenados por nro partida de nacimiento que es única. Tenga en cuenta
que no necesariamente va a fallecer en el distrito donde nació la persona y además puede no haber
fallecido.

   
   
}
program untitled;
const
	valorAlto = 9999;
type

	str20=string[20]; 

	nacimiento=record
		nro:integer;
		nom:str20;
		ape:str20;
		direcion:str20;
		matricula:integer;
		nomyapeM:str20;
		dniM:integer;
		nomyapeP:str20;
		dnip:integer;
	end;
	
	fallecimiento=record
		nro:integer;
		dni:integer;
		nomyape:str20;
		matricula:integer;
		fecha:str20;
		hora:integer;
		lugar:str20;
	end;
	
	registroM=record
		nroN:integer;
		nom:str20;
		ape:str20;
		direccion:str20; matricula:integer; nomyapem:str20; dnim:integer; nomyapeP:str20; dnip:integer; matriculaM:integer; fecha:str20; hora:integer; lugar:str20;
	end;
	
	maestro = file of registroM;
	archivoFallecido = file of fallecimiento;
	archivoNacimiento = file of nacimiento;
	
	vector = array[1..10] of archivoFallecido;
	vectorA = array[1..10] of fallecimiento;

	procedure leer(var arc:archivoNacimiento;var n:nacimiento);
	begin
		if not eof(arc)then
			read(arc,n)
		else
			n.nro := valorAlto;
	end;
	
	procedure leerF(var arc:archivoFallecido;var n:fallecimiento);
	begin
		if not eof(arc)then
			read(arc,n)
		else
			n.nro := valorAlto;
	end;

	procedure minimo(var v:vector;var va:vectorA: var min:fallecimiento);
	var
		i,pos:integer;
	begin
		min.nro = valorAlto;
		pos:=-1;
		
		for i:=1 to 10 do
		begin
			if(va[i].nro < min.nro)then
			begin
				min:=va[i];
				pos:=i;
			end;
		end;
		
		if(pos <> -1)then
			leerF(v[pos], va[pos]);
	end;

	procedure procesar(var m:maestro;var arc:archivoNacimiento; var v:vector; var va:vectorA);
	var
		n:nacimiento;
		min:fallecimiento;
		reg:registroM;
	begin
		leer(arc, n); minimo(v,va,min);
		while(n.nro <> valorAlto)do
		begin
			
			copiarDatos(reg, n);
			
			if(min.nro <> valorAlto)then
			begin
				if(min.nro = n.nro)then
				begin
					copiarDatosFallecimiento(reg, min);
					minimo(v,va,min);
				end;
			end;
			
			write(m, reg);
			leer(arc, n);
			
		end,
	end;

var i : byte;

BEGIN
	
	
END.

