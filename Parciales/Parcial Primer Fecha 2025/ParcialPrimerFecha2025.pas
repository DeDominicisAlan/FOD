{
   
Una plataforma digital organiza cada año una serie de eventos de sesiones musicales en vivo. Cada evento cuenta con múltiples presentaciones realizadas en distintas fechas,
 y un mismo artista puede participar varias veces en el mismo evento un mismo año.
Se dispone de un archivo que contiene la información de cada presentación individual. 
Cada registro indica: el código del artista, el nombre del artista, el año en el que se realizó la presentación, el código del evento, el nombre del evento, la cantidad de "likes" recibidos durante esa presentación, 
la cantidad de "dislikes" recibidos, y el puntaje otorgado por el jurado técnico a dicha presentación. El archivo está ordenado por año, luego por código de evento, y finalmente por código de artista.
Se solicita definir las estructuras de datos necesarias y escribir el módulo que reciba el archivo y genere un informe por pantalla con el siguiente formato de ejemplo:

Resumen de menor influencia por evento.

Año: 2022
Evento: nombre Evento1 (Código: códigoEvento1)
Artista: nombreArtista1 (Código: códigoArtista1)
Likes totales: total likes artista 1
Dislikes totales: total dislikes artista 1
Diferencia: diferencia (likes totales - dislikes totales) de artista 1
Puntaje total del jurado: puntaje total obtenido por el artista 1
Artista: nombreArtistaN (Código: códigoArtistaN)

idem anterior pero para artista N

El artista "nomArtistaMenosinfluyente" fue el menos influyente de nombre Evento1 del año 2022.

Evento: nombreEventoN (Código: códigoEventoN)
idem anterior para cada artista en el evento N
Durante el año 2022 se registraron "nroPresentaciones" de presentaciones de artistas.
Año: N
idem anterior para cada evento del año N

Durante el año N se registraron "nroPresentaciones de presentaciones de artistas.

El promedio total de presentaciones por año es de: "promedio Presentaciones PorAño" presentaciones.

Nota: El artista menos influyente del evento, es aquel con mertor puntaje total del jurado acumulado. 
En caso de empate, se debe elegir al que haya recibido más dislikes, independientemente de la diferencia. 
En caso de que haya empate nuevamente, elegir cualquiera de los que tiene el menor puntaje total del jurado y la mayor cantidad de dislikes.
   
   
}
program Examen;
const	
	valorAlto = 9999;
type

	str4=string[4];
	str20=string[20];

	presentacion=record
		cod:str4;
		nom:str20;
		anio:integer;
		codE:str4; nomE:str20;
		likes:integer;
		dislikes:integer;
		puntaje:integer;
	end;
	
	archivo = file of presentacion;
	
	procedure leer(var a:archivo; var p:presentacion);
	begin
		if not eof(a)then
			read(a, p)
		else p.anio := valorAlto;
	end;

	procedure procesarArchivo(var a:archivo);
	var
		actual:presentacion; likes,dislikes,puntuacion:integer;
		anio,cantanio:integer; cod,codE:str4;
		presentacionesTotal, presentacionesAnio:integer;
		menorNom,nom,nomE:str20; menorlikes:integer; menorpunt:integer;
	begin
		reset(a);
		presentacionestotal:=0; cantanio:=0;
		leer(a, actual);
		while(actual.anio <> valorAlto)do
		begin
			anio:=actual.anio; 
			writeln('Anio: ',anio);
			cantanio:=cantanio+1; presentacionesanio:=0;
			while(anio = actual.anio)do
			begin
				menorNom:= '9999'; menorlikes:=-1; menorpunt:=9999;
				codE:=actual.codE; nomE:=actual.nomE;
				writeln('Evento: ',actual.nomE,' Codigo: ',codE);
				while(anio = actual.anio) and (actual.codE = codE)do
				begin
					cod := actual.cod; nom:=actual.Nom;
					likes:=0; dislikes:=0; puntuacion:=0;
					writeln('Artista ',actual.nom,' Codigo: ',actual.cod);
					while(anio = actual.anio) and (actual.codE = codE)and(actual.cod = cod)do
					begin
						likes:=likes+actual.likes; presentacionesAnio:=presentacionesAnio+1;
						dislikes:=dislikes+actual.dislikes;
						 puntuacion:=puntuacion+actual.puntaje;
						leer(a,actual);
					end;
					
					if(puntuacion < menorpunt)or((puntuacion = menorpunt) and (dislikes >= menorlikes))then
					begin
						menorlikes := dislikes; menorpunt := puntuacion; menorNom := nom;
					end;
					writeln('likes totales: ',likes,' dislikes totales: ', dislikes,' puntaje total: ',puntuacion, ' diferencia: ',likes-dislikes);
					
				end;
				writeln('El artista menos influyente fue ',menorNom,' del evento ',nomE,' del anio ',anio);
			end;
			writeln('Durante el anio ', anio,' se registraron ',presentacionesAnio,' presentaciones');
			presentacionesTotal:=presentacionesTotal+presentacionesAnio;
		end;
		writeln('El promedio total de presentaciones por año es de: ', presentacionesTotal / cantanio ,' presentaciones. ');
		close(a);
	end;

var i : byte;

BEGIN
	
	
END.

