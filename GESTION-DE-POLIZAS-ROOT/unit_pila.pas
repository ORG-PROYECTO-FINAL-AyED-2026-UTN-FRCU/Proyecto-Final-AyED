unit unit_pila;

interface

const
  N = 10;

type
  t_dato = char;

  t_pila = record
    tope, tam: 0..N;
    elem: array [1..N] of t_dato;
  end;

procedure crearpila(var p: t_pila);
procedure apilar(var p: t_pila; x: t_dato);
function pila_llena(p: t_pila): boolean;
function pila_vacia(p: t_pila): boolean;
procedure desapilar(var p: t_pila; var x: t_dato);

implementation

procedure crearpila(var p: t_pila);
begin
  p.tam := 0;
  p.tope := 0;
end;

procedure apilar(var p: t_pila; x: t_dato);
begin
  if not pila_llena(p) then
  begin
    p.tope := p.tope + 1;
    p.elem[p.tope] := x;
    inc(p.tam);
  end;
end;

function pila_llena(p: t_pila): boolean;
begin
  pila_llena := (p.tam = N);
end;

function pila_vacia(p: t_pila): boolean;
begin
  pila_vacia := (p.tam = 0);
end;

procedure desapilar(var p: t_pila; var x: t_dato);
begin
  if not pila_vacia(p) then
  begin
    x := p.elem[p.tope];
    p.tope := p.tope - 1;
    dec(p.tam);
  end;
end;

end.

