program Ejercicio11;
const
	valorAlto = '9999';
type
	
	str4=string[4];
	
	empleado=record
		departamento:str4;
		division:str4;
		nro:str4;
		categoria:1..15;
		horas:integer;
	end;
	
	maestro = file of empleado;
	
	vector = array[1..15]of real;	

procedure cargarVector(var v:vector);
var
	i:integer;
	n:real;
	t:text;
begin	
	assign(t, 'Text.txt');
	reset(t);
	
	for i:=1 to 15 do
	begin
		read(t, n);
		v[i]:=n;
	end;
	
	close(t);
end;

procedure leer(var m:maestro; var e:empleado);
begin
	if(not eof(m))then
		read(m, e)
	else
		e.departamento := valorAlto;
end;

procedure procesar(var m:maestro);
var nro, division, departamento:str4;
MontoE,  MontoD, MontoDp:real;
horasE, horasD, horasDP:integer;
e:empleado;
v:vector;
begin
	reset(m);
	leer(m, e);
	montoE:=0; montoD:=0; montoDp:=0;
	horasE:=0; horasD:=0; horasDP:=0;
	cargarVector(v);
	while(e.departamento <> valorAlto)do
	begin
		departamento := e.departamento;
		writeln('Numero de departamento: ', departamento);
		while(departamento = e.departamento)do
		begin
			division := e.division;
			writeln('Numero de division: ', division);
			while(departamento = e.departamento)and(division = e.division)do
			begin
				nro := e.nro;
				while(nro = e.nro)and(e.departamento = departamento)and(division = e.division)do
				begin
					horasE:=horasE + e.horas;
					horasD:=horasD + e.horas;
					horasDP:=horasDP + e.horas;
					leer(m, e);
				end;
				montoE:= horasE * v[e.categoria];
				montoD := montoD + montoE;
				montoDP:= montoDP + montoE;
				writeln('Nro de Empleado --- Horas --- Importe a cobrar');
				writeln('   ',nro,'   ---   ',horasE,'   ---   ',MontoE:4:2);
				writeln;
				montoE := 0; horasE:=0;
			end;
				writeln('Total de horas division: ',horasD);
				writeln('Monto total por division: ',montoD:4:2);
				writeln;
				horasD:=0;
				montoD:=0;
		end;
		writeln('Total de horas division: ',horasDP);
		writeln('Monto total por division: ',montoDP:4:2);
		writeln; horasDP:=0; montoDP:=0;
	end;	
	
	close(m);
end;

procedure llenarMaestro(var m:maestro);

	procedure leerEmpleado(var e:empleado);
	begin
		write('Ingresa departamento: ');
		readln(e.departamento);
		if(e.departamento <> valorAlto)then
		begin
			write('Ingresa division: ');readln(e.division);
			write('Ingresa nro de empleado: ');readln(e.nro);
			e.categoria:=Random(15)+1;
			e.horas:=Random(8)+1;
		end;
	end;

var
	e:empleado;
begin
	rewrite(m);
	leerEmpleado(e);
	while(e.departamento <> valorAlto)do
	begin
		write(m, e);
		leerEmpleado(e);
	end;
	close(m);
end;

var m:maestro;
n:integer;
BEGIN
		assign(m, 'Maestro.dat');
		writeln('1-Llenar Maestro, 2-Procesar maestro, 0-Salir');
		write('Ingresa una opcion: '); readln(n);
		while(n <> 0)do
		begin
			case n of 
				1:llenarMaestro(m);
				2:procesar(m);
			end;
			writeln('1-Llenar Maestro, 2-Procesar maestro, 0-Salir');
		write('Ingresa una opcion: '); readln(n);
		end;
		
END.

