program ArbolB;
const
	M=4;
type

	alumno=record
		nombre:string;
		apellido:string;
		legajo:integer;
		dni:integer;
		anio:integer;
	end;
	
	Tnodo=record
		cant_datos:integer;
		datos:array[1..M-1]of alumno;
		hijos:array[1..M]of integer;
	end;
	
	arbolB = file of TNodo;

var i : byte;

BEGIN
	
	
END.

{
	b.
	N = (M-1) * A + M * B + C
	
	A = 64, N = 512, C = 4;
	 B = 4,
	
	
	512 = (M-1) * 64 + M* 4+4
	512 = 64M - 64 + 4M + 4;
	512 = 68M-60
	512+60 = 68M;
	572 = 68M;
	572 / 68 = M;
	M = 8,41
	
	c. el valor de M determina la cantidad maxima de claves e hijos que puede tener un nodo de arbol B.
	
	d. Legajo o DNI
	
	e. En el mejor de los casos seria en la raiz, que es por donde se comienza la busqueda del arbolB.
	En cambio el peor de los casos seria en una de las hojas del arbol.
	
	f. en el peor de los casos en un criterio diferente seria hacer una busqueda completa del arbol, buscando en todos los nodos.
}
