program Ejercicio12;
const 	valorAlto = 9999; valorAltoStr='9999';
type
	{año, mes, día, idUsuario y tiempo de
	acceso al sitio de la organización}
	
	str4=string[4];
	
	acceso=record
		anio:integer;
		mes:1..12;
		dia:1..31;
		id:str4;
		tiempo:integer;
	end;
	
	maestro = file of acceso;

	procedure leer(var m:maestro; var dato:acceso);
	begin
		if not eof(m)then
			read(m, dato)
		else
			dato.anio := valorAlto;
	end;

	procedure procesarMaestro(var m:maestro);
	var
		aux,actual:acceso;
		totaldia,totalmes,total,anio:integer;
	begin
		reset(m);
		writeln('Ingresa el anio a buscar: ');
		readln(anio);
		actual.anio:=0;
		
		while(actual.anio <> valorAlto)and(anio <> actual.anio)do
			leer(m, actual);
		
		if(actual.anio <> valorAlto)then
		begin
		total:=0;
		aux.anio := actual.anio;
		writeln('Anio ',actual.anio);
			while(aux.anio = actual.anio)do
			begin
				totalmes:=0;
				writeln('Mes ',actual.mes);
				aux.mes:=actual.mes;
				while(aux.mes = actual.mes)and(aux.anio = actual.anio)do
				begin
					totaldia:=0;
					writeln('Dia ',actual.dia);
					aux.dia := actual.dia;
					while(aux.dia = actual.dia)and(aux.mes = actual.mes)and(aux.anio = actual.anio)do
					begin
						aux.tiempo:=0;
						aux.id := actual.id;
						while(aux.id = actual.id)and(aux.dia = actual.dia)and(aux.mes = actual.mes)and(aux.anio = actual.anio)do
						begin
							aux.tiempo := aux.tiempo + actual.tiempo;
							leer(m, actual);
						end;
						writeln('idUsuario ',aux.id,' Tiempo total de acceso: ',aux.tiempo,' - dia ',aux.dia,' mes ',aux.mes);
						totaldia:=totaldia+aux.tiempo;
					end;
					writeln('Tiempo total de acceso en el dia ',aux.dia,' en el mes ',aux.mes,' es de ',totaldia);
					totalmes:=totalmes+totaldia;
				end;
				writeln('Tiempo total de acceso en el mes ',aux.mes,' es de ',totalmes);
				total:=total+totalmes;
			end;
			writeln('Total tiempo de acceso en el anio ',aux.anio,' es de ',total);
		end;
		close(m);
	end;

var i : byte;

BEGIN
	
	
END.

