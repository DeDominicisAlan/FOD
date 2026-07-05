program Ejercicio1Adicional;
const
	valorAlto = '9999';
type
	
	str4=string[4];
	str20=string[20];
	
	producto=record
		cod:str4;
		nom:str20;
		precio:real;
		stockAct:integer;
		stockMin:integer;
	end;
	
	venta=record
		cod:str4;
		cant:integer;
	end;
	
	maestro = file of producto;
	detalle = file of venta;

	vecArc = array[1..31] of detalle;
	vecVen = array[1..31] of venta;

	procedure leer(var d:detalle;var dato:venta);
	begin
		if not eof(d)then
			read(d, dato)
		else
			dato.cod := valorAlto;
	end;



	procedure procesar(var m:maestro;var va:vecArc;var vv:vecVen);
	var
		p:producto;
		cant:integer;
		i:integer;
	begin
	
		while not eof(m)do
		begin
			read(m, p);
			cant:=0;
			
			for i:=1 to 31 do
			begin
				reset(va[i]);
				leer(va[i], vv[i]);
				while(vv[i].cod <> valorAlto)do
				begin
					if(vv[i].cod = p.cod)then
						cant:=cant+vv[i].cant;
					leer(va[i], vv[i]);
					
				end;
				close(va[i]);
			end;
			
			if(cant > 0)then
			begin
			p.stockAct := p.stockAct - cant;
			seek(m, filepos(m)-1);
			write(m, p);
			end;
			
		end;
	end;

var 
vA:vecArc;
vV:vecVen;
m:maestro; i:integer; s:string;
BEGIN
	reset(m);
	assign(m, 'Maestro.dat');
	for i:=1 to 31 do
	begin
		str(i, s);
		assign(vA[I], 'detalle'+s+'.dat');
	end;
	procesar(m, va,vv);
	close(m);
END.

