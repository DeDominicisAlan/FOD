program Ejercicio14;
const
	valorAlto = '9999';
type

	str20=string[20];

	vuelo=record
		destino:str20;
		fecha:str20;
		hora:integer;
		asientos:integer;
	end;

	reg_Arc=record
		destino:str20;
		fecha:str20;
		hora:integer;
		cantidad:integer;
	end;
	
	vueloL=record
		destino:str20;
		fecha:str20;
		hora:integer;
	end;
	
	lista=^nodo;
	
	nodo=record
		dato:vueloL;
		sig:lista;
	end;
	
	maestro = file of vuelo;
	detalle = file of reg_arc;

	procedure procesarMaestro(var m:maestro;var d1,d2:detalle;var l:lista);
	
		procedure agregarAtras(var l,ult:lista; dato:vueloL);
		var
			aux:lista;
		begin
			new(aux);
			aux^.dato:=dato;
			aux^.sig:=nil;
			if(l = nil)then
				l:=aux
			else
				ult^.sig:=aux;
			ult:=aux;
		end;
	
		procedure leer(var d:detalle;var dato:reg_arc);
		begin
			if not eof(d)then
				read(d, dato)
			else
				dato.destino := valorAlto;
		end;
		
		procedure minimo(var d1,d2:detalle; var min,rd1,rd2:reg_arc);
		begin
			if(rd1.destino < rd2.destino) or ((rd1.destino = rd2.destino)and(rd1.fecha < rd2.fecha)) or ((rd1.destino = rd2.destino)and(rd1.fecha = rd2.fecha) and (rd1.hora < rd2.hora))then
			begin
				min:=rd1;
				leer(d1,rd1)
			end else
				begin
					min:=rd2;
					leer(d2,rd2);
				end;
		end;
	
	var
		min,regd1,regd2:reg_arc;
		reg:vuelo; dato:vueloL;
		cant:integer; ult:lista;
		ventas:integer;
	begin
		reset(d1); reset(d2); reset(m);
		leer(d1, regd1); 
		leer(d2, regd2);
		minimo(d1,d2,min,regd1,regd2);
		write('Ingresa la cantidad de asientos: ');
		readln(cant);
		while not eof(m) do
		begin
			read(m, reg);
			ventas:=0;
			while(min.destino = reg.destino)and(min.fecha = reg.fecha) and(min.hora = reg.hora)do
			begin
				ventas:=ventas+min.cantidad;
				minimo(d1,d2,min,regd1,regd2);
			end;
			
			reg.asientos := reg.asientos - ventas;
			seek(m, filepos(m)-1);
			write(m, reg);
			
			if(reg.asientos < cant)then begin
				dato.destino := reg.destino; dato.fecha := reg.fecha;
				dato.hora := reg.hora;
				agregarAtras(l,ult, dato);
				end;
		
		end;
		close(d1); close(d2); close(m);
	end;

var m:maestro;
d1,d2:detalle;
l:lista;
BEGIN
	assign(m, 'maestro.dat');
	assign(d1, 'detalle1.dat'); assign(d2, 'detalle2.dat');
	l:=nil;
	procesarMaestro(m, d1,d2,l);
END.

