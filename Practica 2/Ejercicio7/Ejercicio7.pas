program Ejercicio7;
const
	valorAlto = '9999';
type
	
	str4=string[4];
	str20=string[20];
	
	alumno=record
		codigo:str4;
		apellido:str20;
		nombre:str20;
		cursadas:integer;
		finales:integer;
	end;

	cursada=record
		cod_alu:str4;
		cod_mat:str4;
		anio:integer;
		aprobado: boolean;
	end;
	
	examen=record
		cod_alu:str4;
		cod_mat:str4;
		fecha:string;
		nota:integer;
	end;

	maestro = file of alumno;
	detalleC = file of cursada;
	detalleE = file of examen;
	
	procedure leerC(var d:detalleC; var c:cursada);
	begin
		if not eof(d)then
			read(d, c)
		else
			c.cod_alu := valorAlto;
	end;
	
	procedure leerE(var d:detalleE; var c:examen);
	begin
		if not eof(d)then
			read(d, c)
		else
			c.cod_alu := valorAlto;
	end;
	
	procedure procesar(var m:maestro; var dc:detalleC; var de:detalleE);
	var
		c:cursada; e:examen;
		al: alumno;
	begin
		reset(m); reset(dc); reset(de);
		leerC(dc, c);
		leerE(de, e);
		while(c.cod_alu <> valorAlto)or(e.cod_alu <> valorAlto)do
		begin
			read(m, al);
			
			while(al.codigo <> c.cod_alu)or(al.codigo <> e.cod_alu)do
				read(m, al);
				
			while(al.codigo = c.cod_alu)or(al.codigo = e.cod_alu)do
			begin 
			
			while(al.codigo = c.cod_alu)do
			begin
				if(c.aprobado)then
					al.cursadas := al.cursadas + 1;
				leerC(dc, c);
			end;
			
			while(al.codigo = e.cod_alu)do
			begin
				if(e.nota >= 4)then
					al.finales := al.finales+1;
				leerE(de, e);
			end;
				
				seek(m, filepos(m)-1);
				write(m, al);
			
				
			end;
		
		end;
		close(M); close(de); close(dc);
	end;

	procedure LlenarMaestro(var m:maestro);
	{alumno=record
		codigo:str4;
		apellido:str20;
		nombre:str20;
		cursadas:integer;
		finales:integer;
	end;}
		procedure leerAlumno(var al:alumno);
		begin
			write('Ingresar codigo: ');
			readln(al.codigo);
			if(al.codigo <> valorAlto)then
			begin
				write('Ingresa el nombre: ');
				readln(al.nombre);
				write('Ingresa el apellido: ');
				readln(al.apellido);
				al.cursadas := 0;
				al.finales :=0;
			end;
		end;
		
	var
		al:alumno;
	begin
		rewrite(m);
		leerAlumno(al);
		while(al.codigo <> valorAlto)do
		begin
			write(m, al);
			leerAlumno(al);
		end;
		close(m);
	end;

	procedure llenarExamenes(var de:detalleE);
	
		procedure leerExamen(var e:examen);
		begin
			write('Ingresa codigo de alumno: ');
			readln(e.cod_alu);
			if(e.cod_alu <> valorAlto)then
			begin
				write('Ingresa codigo de materia: ');
				readln(e.cod_mat);
				write('Ingresa fecha: ');
				readln(e.fecha);
				write('Ingresa nota: ');
				readln(e.nota);
			end;
		end;
	
	var
		e:examen;
	begin
		rewrite(de);
		leerExamen(e);
		while(e.cod_alu <> valorAlto)do
		begin
			write(de, e);
			leerExamen(e);
		end;
		close(de);
	end;
	
	procedure llenarCursadas(var dc:detalleC);
	
		procedure leerCursada(var c:cursada);
		var
			n:integer;
		begin
			write('Ingresa codigo de alumno: ');
			readln(c.cod_alu);
			if(c.cod_alu <> valorAlto)then
			begin
				write('Ingresa codigo de materia: ');
				readln(c.cod_mat);
				write('Ingresa año: ');
				readln(c.anio);
				write('Ingresa resultado (boolean, 1-aprobado, 2-desaprobado): ');
				readln(n);
				if(n = 1)then c.aprobado := true
				else c.aprobado := false;
			end;
		end;
	
	var
		c:cursada;
	begin
		rewrite(dc);
		leerCursada(c);
		while(c.cod_alu <> valorAlto)do
		begin
			write(dc, c);
			leerCursada(c);
		end;
		close(dc);
	end;

	procedure imprimirMaestro(var m:maestro);
	var
		al:alumno;
	begin
		reset(m);
		
		while not eof(m)do
		begin
			read(m, al);
			writeln(al.codigo,' ',al.nombre,' ',al.apellido,' ',al.cursadas,' ',al.finales);
		end;
		
		close(m);
	end;
	
	procedure imprimirDetalles(var de:detalleE;var dc:detalleC);
	var
		e:examen; c:cursada;
	begin
		reset(de); reset(dc);
		writeln;
		writeln('Imprimir examenes');
		writeln;
		while not eof(de)do
		begin
			read(de, e);
			writeln(e.cod_alu, ' ',e.cod_mat,' ',e.fecha,' ',e.nota);
		end;
		
		
		writeln;
		writeln('Imprimir cursadas');
		writeln;
		while not eof(dc)do
		begin
			read(dc, c);
			writeln(c.cod_alu,' ',c.cod_mat,' ',c.anio,' ',c.aprobado);
		end;
		close(dc);close(de);
	end;

var m:maestro;
	i:integer;
	de:detalleE; dc:detalleC;
BEGIN
	assign(m, 'Maestro.dat'); assign(de,'Examenes.dat'); assign(dc, 'Cursadas.dat');
	write('1- Llenar Maestro, 2- Llenar examenes, 3- Llenar cursadas, 4- Procesar, 5- Imprimir Maestro, 6-Imprimir Detalles, 0-Salir');
	readln(i);
	while( i <> 0)do
	begin
		
		case i of
			1:LlenarMaestro(m);
			2:LlenarExamenes(de);
			3:llenarCursadas(dc);
			4:procesar(m, dc,de);
			5:imprimirMaestro(m);
			6:imprimirDetalles(de,dc);
		end;
		
		write('1- Llenar Maestro, 2- Llenar examenes, 3- Llenar cursadas, 4- Procesar, 5- Imprimir Maestro, 6-Imprimir Detalles, 0-Salir');
		readln(i);
	end;
	
END.

