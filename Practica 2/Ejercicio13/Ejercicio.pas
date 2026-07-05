program Ejercicio13;
const
	valorAlto = '9999';
type
	
	str4=string[4];
	str20=string[20];
	
	usuario = record
		nro:str4;
		nomUsu:str20;
		nom:str20;
		ape:str20;
		cant:integer;
	end;
	
	mensaje = record
		nro:str4;
		destino:str4;
		cuerpo:str20;
	end;
	
	maestro = file of usuario;
	detalle = file of mensaje;
	
	vec = array[1..31]of detalle;
	
	procedure leer(var det:detalle; var dato: mensaje);
	begin
		if(not eof(det))then
			read(det, dato)
		else
			dato.nro := valorAlto;
	end;
	
	procedure procesar(var m:maestro; var v:vec);
	var
		cant:integer; t:text;
		usu:usuario; act:mensaje; dia:integer;
	begin
		reset(m); assign(t, 'Informe.txt');
		write('Ingrese el dia: '); readln(dia);
		reset(v[dia]);
		leer(v[dia], act);
		rewrite(t);
		
		while(not eof(m))do
		begin
			read(m, usu);
			cant:= 0;
			
			while(usu.nro = act.nro)do
			begin
				cant:=cant+1;
				leer(v[dia], act);
			end;
			
			usu.cant:= usu.cant + cant;
			seek(m, filepos(m)-1);
			write(m, usu);
			writeln(t, 'Nro_usuario: ', usu.nro, ' Cantidad de mensajes enviados: ', cant); 
		end;
		
		close(v[dia]); close(t);
		close(m);
	end;
	
var
	m:maestro;
	v:vec; i:integer; n:string;
BEGIN
	assign(m, '/var/log/logmail.dat');
	for i:= 1 to 31 do
	begin
		Str(i,n);
		assign(v[i], 'detalle'+n+'.dat');
	end;
	procesar(m,v);
	
END.

