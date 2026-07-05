{
   
1. Archivos Secuenciales
Considere que se tiene un archivo que contiene información de los préstamos otorgados por una empresa financiera que cuenta con varias sucursales. 
Por cada préstamo se tiene la siguiente información: número de sucursal donde se otorgó, DNI del empleado que lo otorgó, número de préstamo, fecha de otorgación y monto otorgado. 
Cada préstamo otorgado por la empresa se considera como una venta. Además, se sabe que el archivo está ordenado por los siguientes criterios: código de sucursal, DNI del empleado y fecha de otorgación (en ese orden).
Se le solicita definir las estructuras de datos necesarias y escribir el módulo que reciba el archivo de datos y genere un informe en un archivo de texto con el siguiente formato:
Informe de ventas de la empresa
Sucursal <numero sucursal>
Empleado: DNI <DNI empleado>
Año
Cantidad de ventas
Monto de ventas
Totales
<Total ventas empleado>
<Monto total empleado>
Empleado: DNI <Dni empleado>
Cantidad total de ventas sucursal:
Monto total vendido por sucursal:
Sucursal <numero sucursal>
Cantidad de ventas de la empresa: Monto total vendido por la empresa:
   
}
program untitled;
const
	valorAlto = '9999';
type
	
	str4=string[4];
	str20=string[20];
	
	fecha=record
		dia:1..31;
		mes:1..12;
		anio:integer;
	end;
	
	prestamo=record
		cod:str4;
		dni:integer;
		nro:str4;
		fec:fecha;
		monto:real;
	end;

	maestro = file of prestamo;

	procedure leer(var m:maestro; var p:prestamo);
	begin
		if not eof(m)then
			read(m, p)
			else
			p.cod := valorAlto;
	end;

	procedure procesarArchivo(var m:maestro);
	var
		cod:str4;dni:integer;
		cant,cantE,cantS,cantTotal:integer; //Cantidad de ventas empleado, sucursal y empresa
		monto,montoE,montoS,montoTotal:real; //Mismo pero con monto
		anio:integer; act:prestamo; t:text;
	begin
		assign(t, 'Texto.txt');
		rewrite(t);
		reset(m);
		leer(m, act);
		canttotal:=0; montoTotal:=0;
		while(act.cod <> valorAlto)do
		begin
			cod:=act.cod;
			cantS:=0; montoS:=0;
			writeln(t,'Sucursal ',cod);
			while(act.cod = cod)do
			begin
				dni:= act.dni;
				montoE:=0; CantE:=0;
				writeln(t,'Empleado: DNI ',dni);
				while(act.cod = cod)and(act.dni = dni)do
				begin
					anio:=act.fec.anio;
					cant:=0; monto:=0;
					while(act.cod = cod)and(act.dni = dni)and(anio=act.fec.anio)do
					begin
						cant:=cant+1; monto:=monto+act.monto;
						leer(m, act);
					end;
					writeln(t,'Anio: ',anio);
					writeln(t,' Cantidad de ventas: ',cant,' Monto de ventas: ',monto:4:2);
					montoE:=montoE+monto; cantE:=cantE+cant;
				end;
				writeln(t,'Totales Cantidad de ventas: ',cantE,' Monto de ventas: ',montoE);
				montoS:=montoS + montoE; cantS:=cantS+cantE;
			end;
			montoTotal:= montoTotal+montos; canttotal:=canttotal+cants;
			writeln(t,'Cantidad total de ventas sucursal: ',cantS);
			writeln(t,'Monto total vendido por sucursal: ',montoS);
		end;
		writeln(t,'Cantidad de ventas de la empresa: ',cantTotal);
		writeln(t,'Monto total vendido por la empresa: ',montoTotal);
		close(m); close(t);
	end;

var i : byte;
m:maestro;

BEGIN
	assign(m, 'Maestro.dat');
	
END.

