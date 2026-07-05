program ejercicio3;
type
	
	str20 = String[20];
	
	empleado=record
		nro:integer;
		apellido:str20;
		nombre:str20;
		edad:integer;
		dni:integer;
	end;
	
	archivo_empleado = file of empleado;

		procedure leerEmpleado(var e:empleado);
		begin
			write('Ingresa apellido: ');
			readln(e.apellido);
			if(e.apellido <> 'fin')then
			begin
				write('Ingresa nombre: ');
				readln(e.nombre);
				e.nro := Random(500);
				e.edad := Random(70)+20;
				e.dni := Random(20000)+10000;
			end;
		end;

	procedure lectura(var a:archivo_empleado);
	var
		e:empleado;
	begin
		rewrite(a);
		leerEmpleado(e);
		while(e.apellido <> 'fin')do
		begin
			write(a, e);
			leerEmpleado(e);
		end;
		close(a);
	end;

	procedure Punto1(var a:archivo_empleado);
	var
		ape,nom:str20;
		e:empleado;
	begin
	
		reset(a);
		if( fileSize(a) > 0)then
		begin
			write('Ingresa el nombre a buscar: ');
			readln(nom);
			write('Ingresa un apellido a buscar: ');
			readln(ape);
			while not eof(a)do
			begin
				read(a, e);
				if(e.nombre = nom) or (e.apellido = ape)then
					writeln('Nombre: ', e.nombre,' Apellido: ', e.apellido,' Edad: ',e.edad,' DNI: ',e.dni,' Nro de empleado: ', e.nro);
			end;
		end;
		close(a);
	end;

	procedure Punto2(var a:archivo_empleado);
	var
		e:empleado;
	begin
		
		reset(a);
		while not eof(a)do
		begin
			read(a, e);
			writeln('Nombre: ', e.nombre,' Apellido: ', e.apellido,' Edad: ',e.edad,' DNI: ',e.dni,' Nro de empleado: ', e.nro);
		end;
		close(a);
		
	end;
	
	procedure Punto3(var a:archivo_empleado);
	var
		e:empleado;
	begin
		
		reset(a);
		while not eof(a)do
		begin
			read(a, e);
			if(e.edad > 70)then
				writeln('Nombre: ', e.nombre,' Apellido: ', e.apellido,' Edad: ',e.edad,' DNI: ',e.dni,' Nro de empleado: ', e.nro);
		end;
		close(a);
		
	end;

	procedure agregarAlFinal(var arc: archivo_empleado);
	var
		e:empleado;
	begin
		reset(arc);
		seek(arc, fileSize(arc));
		leerEmpleado(e);
		while(e.apellido <> 'fin')do
		begin
			write(arc, e);
			leerEmpleado(e);
		end;
		close(arc);
	end;

	procedure modificarEdad(var arc: archivo_empleado);
	var
		e:empleado;
		nro,edad:integer;
		encontre : boolean;
	begin
		reset(arc);
		encontre := false;
		write('Ingresa el nro de empleado a buscar: ');
		readln(nro);
		while (not eof(arc)) and (encontre = false) do
		begin
			read(arc, e);
			if(e.nro = nro)then
			begin
				write('Ingresa la nueva edad del empleado: ');
				readln(edad);
				e.edad := edad;
				seek(arc, filepos(arc)-1);
				write(arc, e);
				encontre:=true;
			end;
		end;
		close(arc);
	end;

	procedure exportar(var arc:archivo_empleado);
	var
		texto: Text;
		e:empleado;
	begin
		reset(arc);
		assign(texto, 'todos_empleados.txt');
		rewrite(texto);
		while(not eof(arc))do
		begin
			read(arc, e);
			writeln(texto, e.nro,' ',e.nombre,' ',e.apellido,' ',e.edad,' ',e.dni);
		end;
		close(arc);
		close(texto);
	end;

	procedure exportarDni(var arc:archivo_empleado);
	var
		texto:text;
		e:empleado;
	begin
		reset(arc);
		
		assign(texto, 'faltaDNIEmpleado.txt');
		rewrite(texto);
		while(not eof(arc))do
		begin
			read(arc, e);
			if(e. dni = 0)then
				writeln(texto, e.nro,' ',e.nombre,' ',e.apellido,' ',e.edad,' ',e.dni);
		end;
		close(arc);
		close(texto);
	end;

	procedure bajafisica(var arc:archivo_empleado);
	var
		e,ult:empleado;
		nro:integer;
	begin
		reset(arc);
		seek(arc, filesize(arc)-1);
		read(arc, ult);
		seek(arc, 0);
		read(arc, e);
		write('Ingresa el numero de empleado a eliminar ');
		readln(nro);
		while(nro <> e.nro)and(not eof(arc))do
			read(arc, e);
		if(nro = e.nro)then
		begin
			seek(arc, filepos(arc)-1);
			write(arc, ult);
			seek(arc, filesize(arc)-1);
			truncate(arc);
			writeln('Se encontro el empleado de numero ',nro,' y se realizo la baja con exito.');
		end
		else writeln('No se encontró el numero de empleado ingresado.');
		close(arc);
	end;

var 
	arc:archivo_empleado;
	nombre:str20;
BEGIN
	write('Ingresar nombre del archivo: ');
	readln(nombre);
	assign(arc, nombre);
	lectura(arc);
	writeln;
	writeln('Punto 1');
	Punto1(arc);
	writeln;
	writeln('Punto 2');
	Punto2(arc);
	writeln;
	writeln('Punto 3');
	Punto3(arc);
	writeln('Punto 4');
	bajafisica(arc);
	agregarAlFinal(arc);
	modificarEdad(arc);
	exportar(arc);
END.

