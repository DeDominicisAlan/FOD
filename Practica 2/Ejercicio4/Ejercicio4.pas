{
Se cuenta con un archivo maestro de productos de una cadena de venta de alimentos congelados. De
cada producto se almacena la siguiente información: código de producto, nombre, descripción, stock
disponible, stock mínimo y precio.
Diariamente se recibe un archivo detalle por cada una de las 30 sucursales de la cadena. Cada archivo
detalle contiene: código de producto y cantidad vendida.
Se solicita desarrollar un procedimiento que reciba los 30 archivos detalle y actualice el stock del archivo
maestro.
Además, deberá generarse un archivo de texto que informe, para aquellos productos cuyo stock
disponible se encuentre por debajo del stock mínimo, los siguientes datos: nombre del producto,
descripción, stock disponible y precio.
Analizar alternativas para la generación de dicho informe: realizarlo en el mismo procedimiento de
actualización o en un procedimiento separado, indicando las ventajas y desventajas de cada opción.
Nota: Todos los archivos se encuentran ordenados por código de producto. En cada archivo detalle
puede haber cero, uno o más registros para un mismo producto.

   
   
}
program untitled;
const
	valorAlto = '9999';
type

	str4=string[4];
	str20=string[20];

	producto=record
		cod:str4;
		nom:str20;
		des:str20;
		stock:integer;
		min:integer;
		precio:real;
	end;
	
	venta=record
		cod:str4;
		cant:integer;
	end;
	
	detalle = file of venta;
	
	vecd = array[1..30]of detalle;
	vecv = array[1..30] of venta;
	
	maestro = file of producto;

	procedure leer(var d: detalle; var rd:venta);
	begin
		if(not eof(d))then
			read(d, rd)
		else
			rd.cod := valorAlto;
	end;

	procedure minimo(var vd: vecd; var vv: vecv;var min:venta);
	var
		minI,i:integer;
	begin
		min.cod := valorAlto;
		minI := -1;
		
		for i := 1 to 30 do
		begin
			if(vv[i].cod <= min.cod)then
			begin
				min:=vv[i];
				minI:=i;
			end;
		end;
	
		if(minI <> -1)then
			leer(vd[minI], vv[minI]);
	end;
	
	procedure procesar(var m:maestro; var vd:vecd; var vv:vecv);
	var
		min:venta;
		pro:producto;
	begin
		minimo(vd,vv,min);
		reset(m);
		while(min.cod <> valorAlto)do
		begin
			read(m, pro);
			while(pro.cod <> min.cod)do
				read(m, pro);
			
			while(pro.cod = min.cod)do
			begin
				pro.stock := pro.stock - min.cant;
				writeln(pro.cod,' ',pro.stock);
				minimo(vd,vv,min);
			end;
			
			seek(m, filepos(m)-1);
			write(m, pro);
		
		end;
		close(m);
	end;

	procedure	generarArchivo(var m:maestro);
	var
		t:text;
		p:producto;
	begin
		reset(m);
		assign(t, 'text.txt');
		rewrite(t);
		while(not eof(m))do
		begin
			read(m,p);
			if(p.stock < p.min)then
				writeln(t, p.nom,' ',p.des,' ',p.stock,' ',p.precio:4:2);
		end;
		close(m);
		close(t);
	end;

procedure generarMaestro(var m:maestro);

	procedure leerProducto(var p:producto);
	begin
		write('Ingresa codigo: ');
		readln(p.cod);
		if(p.cod <> valorAlto)then
		begin
			write('Ingresa nombre: ');
			readln(p.nom);
			write('Ingresa descripcion: ');
			readln(p.des);
			write('Ingresa stock actual: ');
			readln(p.stock);
			write('Ingresa stock minimo: ');
			readln(p.min);
			write('Ingresa precio: ');
			readln(p.precio);
		end;
	end;

var
	p:producto;
begin
	rewrite(m);
	leerProducto(p);
	while(p.cod  <> valorAlto)do
	begin
		write(m,p);
		leerProducto(p);
	end;
	close(m);
end;

var vd:vecd; vv:vecv;
i:integer;
m:maestro;
aux:string;
BEGIN
	assign(m, 'Maestro.dat');
	for i:= 1 to 30 do
	begin
		Str(i, aux);
		assign(vd[i], 'detalle'+aux+'.dat');
		reset(vd[i]);
		leer(vd[i], vv[i]);
	end;
	
	
	//generarMaestro(m);
	procesar(m,vd,vv);
	generarArchivo(m);
	
	for i:= 1 to 30 do
	begin
		close(vd[i]);
	end;
END.

