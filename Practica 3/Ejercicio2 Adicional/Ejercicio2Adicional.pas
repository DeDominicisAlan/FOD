program untitled;
const
	valorAlto= '9999';
type
	
	str4=string[4];
	
	mesa=record
		cod:str4;
		nro:integer;
		cant:integer;
	end;
	
	
	archivo = file of mesa;

	procedure leer(var a:archivo;var dato:mesa);
	begin
		if(not eof(a))then
			read(a, dato)
		else
			dato.cod := valorAlto;
	end;

	procedure minimo(var a:archivo; var min:mesa;var ult:str4);
	var
		aux:mesa;
	begin
		reset(a);  min.cod:=valorAlto;
		while(not eof(a))do
		begin
			read(a, aux);
			if(aux.cod > ult)and(aux.cod < min.cod)then
			begin
				min.cod := aux.cod;
				min.cant:=0;
			end;
		end;
		
		if(min.cod <> valorAlto)then
		begin
		reset(a);
		while(not eof(a))do
		begin
			read(a, aux);
			if(aux.cod = min.cod)then
				min.cant := min.cant + aux.cant;
		end;
		end;
		close(a); 
	end;

	procedure procesarMaestro(var a,m:archivo);
	var
		min:mesa;
		ult:str4;
	begin
		ult := '';
		rewrite(m);
		minimo(a,min,ult);
		while(min.cod <> valorAlto)do
		begin
			write(m, min);
			ult:=min.cod;
			minimo(a,min,ult);
		end;
		close(m);
	end;
	
	procedure imprimir(var m:archivo);
	var
		aux:mesa;
		cant:integer;
	begin
		reset(m);
		cant:=0;
		leer(m, aux);
		while(aux.cod <> valorAlto)do
		begin
			writeln('Codigo de localidad: ',aux.cod,' Total de votos: ',aux.cant);
			cant:=cant+aux.cant;
			leer(m, aux);
		end;
			writeln('Total de votos : ',cant);
		close(m);
	end;

	procedure llenarArchivo(var d:archivo);
	
		procedure leerMesa(var m:mesa);
		begin
			write('Ingresa codigo de localidad: ');
			readln(m.cod);
			if(m.cod <> valorAlto)then
			begin
				m.cant:=Random(100);
				m.nro:=Random(30);
				writeln(m.cant,' ',m.nro);
			end;
		end;
	var
		m:mesa;
	begin
		rewrite(d);
		leermesa(m);
		while(m.cod <> valorAlto)do
		begin
			write(d, m);
			leerMesa(m);
		end;
		close(d);
	end;

var m:archivo;
d:archivo;
BEGIN
	assign(m, 'maestro.dat');
	assign(d, 'detalle.dat');
	llenarArchivo(d);
	procesarMaestro(d, m);
	imprimir(m);
END.

