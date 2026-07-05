{
   Se cuenta con un archivo que posee información de las ventas que realiza una empresa a los diferentes
clientes. Se necesita obtener un reporte con las ventas organizadas por cliente. Para ello, se deberá
informar por pantalla: los datos personales del cliente, el total mensual (mes por mes cuánto compró) y
finalmente el monto total comprado en el año por el cliente. Además, al finalizar el reporte, se debe
informar el monto total de ventas obtenido por la empresa.
El formato del archivo maestro está dado por: cliente (cod cliente, nombre y apellido), año, mes, día y
monto de la venta. El orden del archivo está dado por: cod cliente, año y mes.
Nota: tenga en cuenta que puede haber meses en los que los clientes no realizaron compras. No es
necesario que informe tales meses en el reporte.
   
   
}
program untitled;
const
	valorAlto= '9999';
type
	
	str4=String[4];
	str20=string[20];
	
	cliente=record
		cod:str4;
		nom:str20;
		ape:str20;
		anio:integer;
		mes:integer;
		dia:integer;
		monto:real;
	end;
	
	maestro = file of cliente;

	procedure leer(var m:maestro; var c:cliente);
	begin
		if not eof(m)then
			read(m, c)
		else
			c.cod := valorAlto;
	end;	

	procedure procesar(var m:maestro);
	var
	ant:cliente;
	totalanio,totalcliente,total:real;
	totalmes:real;
	 c:cliente;
	begin
		reset(m);
		leer(m, c);
		totalmes:=0;
		total:=0; totalCliente :=0;
		totalanio:=0; totalcliente:=0;
		writeln('Empresa');
		while( c.cod <> valorAlto)do
		begin
			writeln('Cliente ',c.cod);
			ant.cod := c.cod; 
			while(c.cod = ant.cod)do begin
			writeln('Anio ',c.anio);
			ant.anio := c.anio;
			while(c.anio = ant.anio) and (c.cod = ant.cod)do
			begin
				ant.mes := c.mes;
				while(c.cod = ant.cod)and(c.anio = ant.anio) and (c.mes = ant.mes)do
				begin
					total:=total + c.monto; totalmes:=totalmes+c.monto;
					totalanio:=totalanio+c.monto; totalcliente := totalcliente + c.monto;
					writeln('Venta: ',c.monto:5:2);
					leer(m, c);
				end;
				writeln('Mes ',ant.mes,' total de ventas: ',totalmes:5:2);
				totalmes:=0;
			end;
			writeln('Anio ',ant.anio,' total de ventas: ',totalanio:5:2);
			totalanio:=0;
		end;
		writeln('Cliente ',ant.cod,' total de ventas: ',totalcliente:5:2);
		totalcliente:=0;
		end;
		writeln('Total de ventas de la empresa: ',total:5:2);
		close(m);
	end;

	PROCEDURE leerMaestro(VAR m:maestro);
		
		procedure leerCliente(var c:cliente);
		begin
			write('Ingresa codigo de cliente: ');
			readln(c.cod);
			if(c.cod <> valorAlto)then
			begin
				write('Ingresa anio: ');
				readln(c.anio);
				write('Ingresa mes: ');
				readln(c.mes);
				c.monto :=Random(20000);
				writeln('Monto de compra: ',c.monto:5:2);
			end;
		end;
	

	var
		c:cliente;
	begin
		rewrite(m);
		leerCliente(c);
		while(c.cod <> valorAlto)do
		begin
			write(m, c);
			leerCliente(c);
		end;
		close(M);
	end;

var
	m:maestro;
	n:integer;
BEGIN
	assign(m,'Maestro.dat');
	writeln('1- Leer Maestro, 2-Procesar, 0 - Salir');
	write('Ingresa una opcion: ');
	readln(n);
	while( n <> 0)do
	begin
	case n of
		1:leerMaestro(m);
		2:Procesar(m);
	end;
	write('Ingresa una opcion: ');
	readln(n);
	end;
	
END.

