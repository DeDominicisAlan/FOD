{La editorial X, autora de diversos semanarios, posee un archivo maestro con la información
correspondiente a las diferentes emisiones de los mismos.
 De cada emisión se registra: fecha, código de semanario, nombre del semanario, descripción, precio, total de ejemplares y total de ejemplares vendidos.
 
Mensualmente se reciben 100 archivos detalles con las ventas de los semanarios en todo el país.
La información que poseen los detalles es la siguiente: fecha, código de semanario y cantidad de ejemplares vendidos.
Realice las declaraciones necesarias, la llamada al procedimiento y el
procedimiento que recibe el archivo maestro y los 100 detalles y realice la actualización del archivo
maestro en función de las ventas registradas. 

Además deberá informar fecha y semanario que tuvo más
ventas y la misma información del semanario con menos ventas.

Nota: Todos los archivos están ordenados por fecha y código de semanario. No se realizan ventas de
semanarios si no hay ejemplares para hacerlo}
program Ejercicio16;
const
	valorAlto='9999';
type

	str4=string[4];
	str20=string[20];
	
	fecha=record
		dia:integer;
		mes:integer;
	end;
	
	emision = record
		fec:fecha;
		cod:str4;
		nom:str20;
		des:str20;
		precio:real;
		total:integer;
		vendidos:integer;
	end;
	
	regdet=record
		fec:fecha;
		cod:str4;
		cant:integer;
	end;
	
	maestro = file of emision;
	detalle = file of regdet;
	
	vecdet=array[1..100]of detalle;
	vecreg=array[1..100]of regdet;
	
	procedure leer(var d:detalle; var dato:regdet);
	begin
		if not eof(d)then
			read(d, dato)
		else
			dato.cod := valorAlto;
	end;

	procedure minimo(var v:vecdet; var vr:vecreg; var min:regdet);
	var
		i,posmin:integer;
	begin
		min.cod := valorAlto;
		posmin:=-1;
		
		for i:=1 to 100 do
			if( (vr[i].cod < min.cod) or ((vr[i].cod = min.cod)and(vr[i].fec.mes < min.fec.mes)) or ((vr[i].cod = min.cod)and(vr[i].fec.mes = min.fec.mes)and(vr[i].fec.dia < min.fec.dia)) )then
			begin
				posmin:=i;
				min:=vr[i];
			end;
		
		if(posmin <> -1)then
			leer(v[posmin], vr[posmin]);
	end;

	procedure procesarMaestro(var m:maestro; var v:vecdet; var vr:vecreg);
	var
		min:regdet;
		fecMax, fecMin:fecha;
		cantMin, cantMax:integer;
		codmax,codmin:str4;
		e:emision;
	begin
		reset(m);
		cantMin := 9999; cantMax:=-1;
		minimo(v,vr,min);
		while not eof(m) do
		begin
			read(m, e);
			
			while(e.cod = min.cod)and(e.fec.dia = min.fec.dia)and(e.fec.mes = min.fec.mes)do
			begin
				e.vendidos := e.vendidos + min.cant;
				minimo(v,vr,min);
			end;
			
			if(e.vendidos < cantMin)then
			begin
				cantMin:=e.vendidos;
				fecmin:=e.fec;
				codmin:=e.cod;
			end 
			
			if(e.vendidos > cantMax)then
			begin
				cantMax:=e.vendidos;
				fecmax:=e.fec;
				codmax:=e.cod;
			end;
			
			seek(m, filepos(M)-1);
			write(m, e);
			
		end;
		writeln('El semanario con mas ventas es ',codmax,' con ',cantmax,' ventas de la fecha ',fecmax.dia,'/',fecmax.mes);
		writeln('El semanario con menos ventas es ',codmin,' con ',cantmin,' ventas de la fecha ',fecmin.dia,'/',fecmin.mes);
		close(M);
	end;

BEGIN
	
	
END.

