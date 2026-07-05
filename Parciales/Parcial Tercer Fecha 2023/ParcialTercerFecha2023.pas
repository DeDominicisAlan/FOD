program untitled;
const
	VA = '9999';
type

	str4= string[4];
	str20=string[20];

	producto = record
		cod:str4;
		nom:str20;
		precio:real;
		stockactual:integer;
		stockminimo:integer;
	end;
	
	venta=record
		cod:str4;
		cant:integer;
	end;
	
	detalle = file of venta;
	maestro = file of producto;
	
	vectorD = array [1..20] of detalle;
	vectorV = array [1..20] of venta;
	
	procedure generarMaestro(var m:maestro);
	var
		pro:producto; i:integer; n:string;
	begin
	
		rewrite(m);
		
		 for i := 1 to 5 do
        begin
            Str(i,n);
            pro.cod := '000' +  n;
            pro.nom := 'Producto'+n;            pro.precio := Random(10000)+1;
            pro.stockActual := Random(10000) + 1; 
            pro.stockMinimo := 1;
            
            write(m, pro);
        end;
		
		close(m);
	
	end;
	
	procedure leer(var d:detalle; var v:venta);
	begin
		if not eof(d)then
			read(d, v)
		else
			v.cod := VA;
	end;
	
	procedure minimo(var vd:vectorD;var vv:vectorV; var min:venta);
	var
		pos,i:integer;
	begin
		pos:=-1;
		min.cod := va;
		
		for i:=1 to 20 do
		begin
			if(vv[i].cod < min.cod)then
			begin
				min := vv[i];
				pos:= i;
			end;
		end;
		
		if(pos <> -1)then
			leer(vd[pos], vv[pos]);
	end;
	
	procedure procesarArchivo(var m:maestro; var vd:vectorD; var vv:vectorV);
	var
		min:venta;
		act:producto;
		cant:integer; t:text;
	begin
	assign(t, 'Informe.txt');
		reset(m); rewrite(t);
		
		minimo(vd,vv,min);
		while not eof(m)do
		begin
			read(m, act); cant:=0;
			
			while(act.cod = min.cod)do
			begin
					cant:=cant+min.cant;
					minimo(vd,vv,min);
			end;
			
			act.stockActual := act.stockActual - cant;
			writeln(act.cod,' ',cant);
			if(cant * act.precio > 10000)then
			begin
				writeln(t, 'Codigo: ',act.cod,' Nombre: ',act.nom,' Precio: ',act.precio:5:2,' Stock actual: ',act.stockactual,' Stock minimo: ',act.stockminimo);
			end;
			
			seek(m, filepos(m)-1);
			write(m, act);
			
		end;
		close(m); close(t);
	end;
	
var m:maestro;
vd : vectorD; vv:vectorV;
i:integer; s:string;
BEGIN
	assign(m, 'Maestro.dat');
	generarMaestro(m);
	for i:=1 to 20 do
	begin
		str(i, s);
		assign(vd[i], 'Detalle'+s+'.dat');
		reset(vd[i]);
		leer(vd[i], vv[i]);
	end;
	
	procesarArchivo(m, vd,vv);
	
	for i:=1 to 20 do
		close(vd[i]);
	
END.

