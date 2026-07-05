program ejercicio5;
type

	str20=string[20];
	str40=string[40];

	celular=record
		cod:integer;
		nombre:str20;
		descripcion: str40;
		marca:str20;
		precio:real;
		stockMin:integer;
		stockAct:integer;
	end;
	
	archivo_celular = file of celular;

	procedure cargar(var arc:archivo_celular;var texto:text);
	var
		e:celular;
	begin
		reset(texto);
		rewrite(arc);
		while not eof(texto)do
		begin
			readln(texto, e.cod, e.precio, e.marca);
			readln(texto, e.stockAct, e.stockMin, e.descripcion);
			readln(texto, e.nombre);
			write(arc, e);
		end;
		
		close(texto);
		close(arc);
		writeln('Archivo cargado.');
	end;

	procedure listarDatosStock(var arc:archivo_celular);
	var
		c:celular;
	begin
		reset(arc);
		while not eof(arc)do
		begin
			read(arc, c);
			if(c.stockAct < c.stockMin)then
				writeln(c.cod,' ',c.nombre,' ',c.descripcion);
		end;
		close(arc);
	end;
	
	procedure listarDatosDes(var arc:archivo_celular);
	var
		c:celular;
	begin
		reset(arc);
		while not eof(arc)do
		begin
			read(arc, c);
			if(c.descripcion <> '')then
				writeln(c.cod,' ',c.nombre,' ',c.descripcion);
		end;
		close(arc);
	end;

	procedure exportar(var arc:archivo_celular;var texto:text);
	var
		c:celular;
	begin
		rewrite(texto);
		reset(arc);
		while( not eof(arc))do
		begin
			read(arc, c);
			writeln(texto, c.cod,' ',c.precio,' ',c.marca);
			writeln(texto, c.stockAct,' ',c.stockMin,' ',c.descripcion);
			writeln(texto, c.nombre); 
		end;
		close(arc); close(texto);
	end;
	
	procedure exportarSinStock(var arc:archivo_celular);
	var
		c:celular;
		t:text;
	begin
		assign(t, 'SinStock.txt');
		rewrite(t);
		reset(arc);
		while( not eof(arc))do
		begin
			read(arc, c);
			if(c.stockAct = 0)then
			begin
			writeln(t, c.cod,' ',c.precio,' ',c.marca);
			writeln(t, c.stockAct,' ',c.stockMin,' ',c.descripcion);
			writeln(t, c.nombre); 
			end;
		end;
		close(arc); close(t);
	end;

	procedure agregarCelular(var arc:archivo_celular; var texto:text);
	var
			c:celular;
	begin
		reset(arc);
		seek(arc, filesize(arc));
		rewrite(texto);
		write('Ingresa el nombre del celular: (Ingresa "fin" para finalizar el ingreso)');
		readln(c.nombre);
		while(c.nombre <> 'fin')do
		begin
			write('Ingresa el codigo: ');
			readln(c.cod);
			write('Ingresa el precio: ');
			readln(c.precio);
			write('Ingresa el stock minimo: ');
			readln(c.stockMin);
			write('Ingresa el stock actual: ');
			readln(c.stockAct);
			write('Ingresa la marca: ');
			readln(c.marca);
			write('Ingresa la descripcion: ');
			readln(c.descripcion);
			write(arc, c);
			write('Ingresa nombre del celular: ');
			readln(c.nombre);
		end;
		close(arc);
		close(texto);
	end;

	procedure modificarStock(var arc:archivo_celular);
	var
		c:celular;
		nom:str20;
		stock:integer;
	begin
		reset(arc);
		if(filesize(arc) > 0)then
		begin
		writeln('Ingresa el nombre del celular: ');
		readln(nom);
		read(arc, c);
		while( not eof(arc) ) and (nom <> c.nombre)do
		begin
			read(arc, c);
		end;
		if(c.nombre = nom)then
		begin
			write('Ingresa el stock nuevo : ');
			readln(stock);
			c.stockAct := stock;
			seek(arc, filepos(arc)-1);
			write(arc, c);
		end;
		end;
		close(arc);
	end;

var 

	arc_celular: archivo_celular;
	opcion:integer;
	texto:text;
BEGIN
	assign(arc_celular, 'Maestro.dat'); 		assign(texto, 'celulares.txt');
	writeln('1-Cargar datos');
	writeln('2-Listar datos que tengan stock menor al minimo');
	writeln('3-Listar datos que contengan descripcion');
	writeln('4-Exportar a texto');
	writeln('0-Cerrar programa');
	write('Ingresa una opcion: '); readln(opcion);
	while(opcion <> 0)do
	begin
	
	case opcion of
		 1: 
			cargar(arc_celular,texto);
		
		 2:
			listarDatosStock(arc_celular);
		
		 3:
			listarDatosDes(arc_celular);
		
		 4:
			exportar(arc_celular,texto);
		 5:
			agregarCelular(arc_celular, texto);
		 6:
			modificarStock(arc_celular);
			7: 			exportarSinStock(arc_celular);

	end;
	write('Ingresa una opcion: '); readln(opcion);
	end;
END.

