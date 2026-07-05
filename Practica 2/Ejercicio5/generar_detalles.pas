program GenerarDetalles;
uses crt, sysutils;

const
  df = 5;

type
  r10 = 2020..2030;
  r12 = 1..12;
  r31 = 1..31;
  str4 = string[4];

  fecha = record
    dia: r31;
    mes: r12;
    anio: r10;
  end;

  campo = record
    cod: str4;
    fec: fecha;
    tiempo: integer;
  end;

var
  i, j: integer;
  f: file of campo;
  dato: campo;
  archivo: string;

function randomFecha: fecha;
begin
  with randomFecha do
  begin
    dia := random(28) + 1; // Para evitar errores de fecha inválida
    mes := random(12) + 1;
    anio := 2025; // Año fijo para simplificar
  end;
end;



begin
  Randomize;
  for i := 1 to df do
  begin
    archivo := 'detalle' + IntToStr(i) + '.dat';
    assign(f, archivo);
    rewrite(f);
    for j := 1 to 5 do
    begin
			writeln('archivo',j);
			write('Ingresa el codigo: ');
      readln(dato.cod);
      dato.fec := randomFecha;
      dato.tiempo := random(50) + 10; // Tiempo entre 10 y 59
      write(f, dato);
    end;
    close(f);
  end;
  writeln('Archivos detalle1.dat a detalle5.dat generados correctamente.');
end.
