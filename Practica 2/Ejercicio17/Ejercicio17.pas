{
   Una concesionaria de motos de la Ciudad de Chascomús, posee un archivo con información de las
motos que posee a la venta. 
De cada moto se registra: código, nombre, descripción, modelo, marca y stock actual. 

Mensualmente se reciben 10 archivos detalles con información de las ventas de cada uno
de los 10 empleados que trabajan. De cada archivo detalle se dispone de la siguiente información:
código de moto, precio y fecha de la venta. 

Se debe realizar un proceso que actualice el stock del
archivo maestro desde los archivos detalles. 

Además se debe informar cuál fue la moto más vendida.

NOTA: Todos los archivos están ordenados por código de la moto y el archivo maestro debe ser recorrido
sólo una vez y en forma simultánea con los detalles.

   
}
program Ejercicio17;
const
	valorAlto='9999';
type
	
	str20=string[20];
	str4=string[4];
	
	moto=record
		cod:str4;
		nom:str20;
		des:str20;
		modelo:str20;
		marca:str20;
		stock:integer;
	end;
	
	venta=record
		cod:str4;
		precio:real;
		fecha:str20;
	end;
	
	maestro = file of moto;
	detalle = file of venta;
	
	vectorD = array [1..10]of detalle;
	vectorV = array [1..10]of venta;
	
	procedure leer(var d:detalle; var dato:venta);
	begin
		if not eof(d)then
			read(d, dato)
		else
			dato.cod := valorAlto;
	end;
	
	procedure actualizarMaestro(var m:maestro; var vd:vectord; var vv:vectorV);
	
		procedure minimo(var vd:vectord;var vv:vectorV; var min:venta);
		var
			i,pos:integer;
		begin
			min.cod := valorAlto;
			pos := -1;
			for i:=1 to 10 do
				if(vv[i].cod < min.cod)then
				begin
					min := vv[i];
					pos:=i;
				end;
			if(pos <> -1)then
				leer(vd[pos], vv[pos]);
		end;
	
	var
		i:integer;
		min:venta; regm:moto;
		cantMax,cant:integer; codMax:str4;
	begin
		reset(m);
		for i:=1 to 10 do
		begin	
			reset(vd[i]);
			leer(vd[i], vv[i]);
		end;
		minimo(vd,vv,min);
		cantMax := -1;
		while(min.cod <> valorAlto)do
		begin
			read(m, regm); cant:=0;
			
			while(regm.cod <> min.cod)and (not eof(m))do
				read(m, regm);
			
			while(regm.cod = min.cod)do
			begin
				cant:=cant+1;
				minimo(vd,vv,min);
			end;
			
			if(cant > cantMax)then
			begin
				cantMax := cant;
				codMax := regm.cod;
			end;
			
			regm.stock := regm.stock - cant;
			seek(m, filepos(m)-1);
			write(m, regm);
			
		end;
		if(cantMax <> -1)then
			writeln('La moto mas vendida es ',codMax,' con ',cantMax,' ventas');
		for i:=1 to 10 do
			close(vd[i]);
		close(M);
	end;

var i : byte;

BEGIN
	
	
END.

