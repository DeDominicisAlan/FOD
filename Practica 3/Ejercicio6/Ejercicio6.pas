program untitled;
{Se cuenta con un archivo que almacena información sobre especies de aves en peligro de
extinción. De cada especie se registran los siguientes datos: código, nombre de la especie, familia,
descripción y zona geográfica. El archivo no se encuentra ordenado por ningún criterio.
Se desea desarrollar un programa que permita eliminar especies de aves extintas. Para ello, el
programa deberá contar con dos procedimientos:
Un procedimiento que, dado el código de una especie, la marque como borrada (baja lógica). En
caso de querer eliminar múltiples especies, este procedimiento podrá invocarse repetidamente.
Un procedimiento que realice la compactación del archivo (baja física), eliminando
definitivamente aquellas especies marcadas como borradas. Para ello, cada vez que se elimine un
registro, se deberá reemplazar su posición con el último registro del archivo y luego eliminar dicho
último registro, evitando así dejar espacios vacíos y registros duplicados.
Implemente además una variante de este procedimiento de compactación en la cual el archivo
sea truncado una única vez al finalizar el proceso.
}
type
	
	str20 = string[20];

	ave=record
		cod:integer;
		nom:str20;
		familia:str20;
		des:str20;
		zona:str20;
	end;
	
	archivo = file of ave;

procedure bajaLogica(var arc:archivo);
var
	a:ave;
	encontre:boolean;
	cod:integer;
begin
reset(arc);
	write('Ingresa el codigo a eliminar: ');
	readln(cod);
	while(cod <> 0)do
	begin
		encontre:=false;
		
		while(not eof(arc))and(encontre = false)do
		begin
				read(arc, a);
				if(a.cod = cod)then
					encontre:=true;
		end;
		
		if(encontre)then
		begin
			a.cod := a.cod * -1;
			seek(arc, filepos(arc)-1);
			write(arc, a);
			encontre:=false;
			writeln('Se efectuó la baja logica exitosamente. ');
		end else
			writeln('El codigo ingresado no existe. ');
		
		write('Ingresa el codigo a eliminar: ');
		readln(cod);
	end;
	close(arc);
end;

procedure bajaFisica(var arc:archivo);
var
	ult,reg:ave;
	pos:integer;
begin
	reset(arc);
	while(not eof(arc))do
	begin
		pos:=filepos(arc);
		read(arc, reg);
		if(reg.cod < 0)then
		begin
		
			if(pos < filesize(arc)-1)then
			begin
			seek(arc, filesize(arc)-1);
			read(arc, ult);
			seek(arc, pos);
			write(arc, ult);
			seek(arc, pos);
			end;
			
			seek(arc, filesize(arc)-1);
			truncate(arc);
			seek(arc, pos);
			writeln('Se efectuó la baja fisica correctamente.');
			
			end;
		end;
		
		close(arc);
	end;



procedure bajafisicaUnTrunc(var arc:archivo);
var
	pos,i:integer;
	reg,ult:ave;
begin
	reset(arc);
	i:=0;
	while(filepos(arc) < filesize(arc)-i)do
	begin
		pos:=filepos(arc);
		read(arc, reg);
		if(reg.cod < 0)then
		begin
			i:=i+1;
			if(pos < filesize(arc)-i)then
			begin
			seek(arc, filesize(arc)-i);
			read(arc, ult);
			seek(arc, pos);
			write(arc, ult);
			seek(arc, pos);
		end;
		
		end;
	end;
		seek(arc, filesize(arc)-i);
		truncate(arc);
	close(arc);
end;

var
	arc:archivo;

BEGIN
	bajaLogica(arc);
	
END.

