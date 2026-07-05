program generar_detalles_ordenados;
uses crt;
const
  df = 10;

type
  str4 = string[4];

  caso = record
    cod: str4;
    cepa: str4;
    casosAc: integer;
    casosNu: integer;
    casosRe: integer;
    casosFa: integer;
  end;

  detalle = file of caso;

const
  totalCasos = 5;
  codigos: array[1..totalCasos] of str4 = ('a', 'a', 'b', 'b', 'c');
	cepas:   array[1..totalCasos] of str4 = ('1', '2', '1', '2', '1');

var
  i, j: integer;
  d: detalle;
  a: string;
  r: caso;

begin
  clrscr;
  randomize;

  for i := 1 to df do
  begin
    Str(i, a);
    assign(d, 'detalle' + a + '.dat');
    rewrite(d);

    for j := 1 to totalCasos do
    begin
      r.cod := codigos[j];
      r.cepa := cepas[j];
      r.casosAc := random(100);
      r.casosNu := random(100);
      r.casosRe := random(50);
      r.casosFa := random(30);
      write(r.cod,' ',r.cepa,' | ');
      write(d, r);
    end;

    close(d);
    writeln('Generado detalle', i, '.dat');
  end;

  writeln('Todos los archivos detalle fueron generados con exactamente las combinaciones válidas y en orden.');
end.
