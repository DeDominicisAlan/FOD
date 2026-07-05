{
   Se cuenta con un archivo con información de los casos de COVID-19 registrados en los diferentes hospitales
de la Provincia de Buenos Aires cada día. Dicho archivo contiene: código de localidad, nombre de localidad,
código de municipio, nombre de municipio, código de hospital, nombre de hospital, fecha y cantidad de casos
positivos detectados. El archivo está ordenado por localidad, luego por municipio y luego por hospital.
   
}


program Ejercicio18;
const
	valorAlto = '9999';
type
	
	str4=string[4];
	str20=string[20];
	
	hospital=record
		codL:str4;
		codM:str4;
		codH:str4;
		nomL:str20;
		nomM:str20;
		nomH:str20;
		fecha:str20;
		cant:integer;
	end;
		
	archivo = file of hospital;
		
	procedure leer(var a:archivo;var d:hospital);
	begin
		if(not eof(a))then
			read(a,d)
		else
			d.codL := valorAlto;
	end;
	
	procedure procesar(var m:archivo);
	var
		t:text;
		nomL, nomM:str20;
		total,totalM, totalH, totalL:integer;
		codL,codM,codH:str4;
		min:hospital;
	begin
		assign(t, 'texto.txt');
		rewrite(t); reset(m);
		leer(m, min);
		total:=0;
		while(min.codL <> valorAlto)do
		begin
			codL := min.codL; nomL := min.nomL;
			totalL:=0;
			writeln('Nombre: ',min.nomL);
			while(min.codL = codL)do
			begin
				codM:=min.codM; nomM:=min.nomM;
				writeln('Nombre: ',min.nomM);
				totalM:=0;
				while(min.codL = codL)and(min.codM = codM)do
				begin
					codH:=min.codH;
					totalH:=0;
					write('Nombre ',min.nomH);
					while(min.codL = codL)and(min.codM = codM)and(min.codH = codH)do
					begin
						totalH:= totalH+min.cant;
						leer(m, min);
					end;	
					writeln(' Cantidad de casos: ', totalH);
					writeln;
					totalM:= totalM + totalH;
				end;
				writeln('Cantidad de casos: ',totalM,' Municipio ',codM);
				totalL:=totalL+totalM;
				if(totalM > 1500)then
					writeln(t,nomL,' ',nomM,' ',totalM);
			end;
			writeln('Cantidad de casos: ',totalL,' Localidad ',codL);
			total:=total+totalL;
		end;
		writeln('Cantidad de casos total en la provincia: ',total);
		close(m); close(t);
	end;

	procedure ingresarDatos(var m:archivo);
	
		procedure leerHospital(var h:hospital);
		begin
			write('Ingresar codigo de localidad: ');
			readln(h.codL);
			if(h.codL <> valorAlto)then
			begin
				write('Ingresar codigo de municipio: ');
				readln(h.codM);
				write('Ingresar codigo de hospital: ');
				readln(h.codH);
				write('Ingresar nombre de localidad: ');
				readln(h.nomL);
				write('Ingresar nombre de municipio: ');
				readln(h.nomM);
				write('Ingresar nombre de hospital: ');
				readln(h.nomH);
				write('Ingresa cantidad de casos: ');
				readln(h.cant);
			end;
		end;
	
	var
		h:hospital;
	begin
		rewrite(m);
		leerHospital(h);
		while(h.codL <> valorAlto)do
		begin
			write(m, h);
			leerHospital(h);
		end;
		close(m);
	end;

var m:archivo;

BEGIN
	assign(m, 'Maestro.dat');
	//ingresarDatos(m);
	procesar(m);
END.

