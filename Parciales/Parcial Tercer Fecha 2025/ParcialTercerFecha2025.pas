{
   ParcialTercerFecha2025.pas
   
   Copyright 2026 alanj <alanj@ALAN>
   
   This program is free software; you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation; either version 2 of the License, or
   (at your option) any later version.
   
   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.
   
   You should have received a copy of the GNU General Public License
   along with this program; if not, write to the Free Software
   Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston,
   MA 02110-1301, USA.
   
   
}


program untitled;
const
	valorAlto = 9999;
type
	
	str4=string[4]; str20=string[20];

	mascota=record
		cod:integer;
		nom:str20;
		especie:str20;
		edad:integer;
		duenio:str20;
		telefono:integer;
	end;
	
	maestro = file of mascota;
	
	function existeMascota(var m:maestro; cod:integer):integer;
	var
		reg:mascota;
	begin
		existeMascota:=0;
		while (not eof(m)) and (existeMascota = 0)do
		begin
			read(m, reg);
			if(reg.cod = cod)then
				existeMascota:=filepos(m)-1;
		end;
	end;
	
	procedure leerMascota(var m:mascota);
	begin
		write('Ingresa codigo: '); readln(m.cod);
		write('Ingresa nombre de la mascota: '); readln(m.nom);
		write('Ingresa especie de la mascota: '); readln(m.especie);
		write('Ingresa la edad de la mascota: '); readln(m.edad);
		write('Ingresa duenio de la mascota: '); readln(m.duenio);
		write('Ingresa telefono del duenio: '); readln(m.telefono);
	end;
	
	procedure altaMascota(var m:maestro);
	var
		pos:integer; 
		mas,reg:mascota;
	begin
		reset(m);
		leerMascota(mas);
		pos:=existeMascota(m, mas.cod);
		seek(m, 0); //Vuelvo al principio;
		if(pos = 0)then
		begin
			read(m, reg);
			if(reg.cod <> 0)then
			begin
			seek(m, reg.cod * -1);
			read(m, reg);
			seek(m, filepos(m)-1);
			write(m, mas);
			seek(m, 0);
			write(m, reg);
			end else
			begin
				seek(m, filesize(m));
				write(m, mas);
			end;
		end else
			writeln('El codigo de mascota ya existe.');
		close(M);
	end;
	
	procedure bajaMascota(var m:maestro);
	var
		pri,reg:mascota;
		cod,pos:integer;
	begin
		reset(m);
		write('Ingresa el codigo a borrar: ');
		readln(cod);
		pos := existeMascota(m, cod);
		seek(m, 0);
		if(pos <> 0)then
		begin
			read(m, pri);
			reg.cod := pri.cod;
			seek(m, pos);
			write(m, reg);
			
			pri.cod := pos*-1;
			seek(m, 0);
			write(m, pri);
		end else writeln('El codigo de mascota ingresado no existe.');
		close(m);
	end;

procedure iniciarMaestro(var m:maestro);
var
	mas:mascota;
begin
	reset(m);
	mas.cod:=0; mas.nom:=''; mas.duenio:='';mas.telefono:=0;mas.edad:=0;mas.especie:='';
	write(m, mas);
	close(m);
end;

procedure imprimirMaestro(var m: maestro);
var
	reg: mascota;
begin
	reset(m);
	
	writeln('--- CONTENIDO DEL ARCHIVO MAESTRO ---');
	
	// Leemos la cabecera por separado para mostrar el estado de la lista invertida
	if not eof(m) then
	begin
		read(m, reg);
		writeln('Cabecera (Posicion 0) - Proximo espacio libre: ', reg.cod * -1);
		writeln('--------------------------------------');
	end;

	// Recorremos el resto del archivo
	while not eof(m) do
	begin
		read(m, reg);
		
		// FILTRO: Solo imprimimos si el registro está ACTIVO (codigo positivo y mayor a cero)
		if (reg.cod > 0) then
		begin
			writeln('Codigo: ', reg.cod);
			writeln('Nombre: ', reg.nom);
			writeln('Especie: ', reg.especie);
			writeln('Edad: ', reg.edad);
			writeln('Duenio: ', reg.duenio);
			writeln('Telefono: ', reg.telefono);
			writeln('--------------------------------------');
		end
		else if (reg.cod < 0) then
		begin
			// Opcional: Por si querés ver visualmente en pantalla qué posiciones están borradas
			writeln('[Registro Borrado] - Siguiente enlace: ', reg.cod * -1);
			writeln('--------------------------------------');
		end;
	end;
	
	close(m);
end;

var m:maestro;
i:integer;
BEGIN
	assign(m, 'Maestro.dat');
	rewrite(m);
	iniciarMaestro(m);
	for i:= 1 to 5 do
	begin
		altaMascota(m);
		bajaMascota(m);
		imprimirMaestro(m);
	end;
	
END.

