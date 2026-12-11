unit unit_pila_pol;

interface
uses
  archivo_polizas;
type
  t_dato = t_reg_polizas;
  t_punt = ^t_nodo;
  t_nodo = record
    info : t_dato;
    sig : t_punt;
  end;
  t_pila = record
    tam : word;
    tope : t_punt;
  end;
procedure crear_pila (var p:t_pila);
function pila_vacia (var p:t_pila):boolean;
function pila_llena (var p:t_pila):boolean;
procedure apilar (var p:t_pila ; x:t_dato);
procedure desapilar (var p:t_pila ; var x:t_dato);
implementation
procedure crear_pila (var p:t_pila);
begin
  p.tam:=0;
  p.tope:= nil;
end;
function pila_vacia (var p:t_pila):boolean;
begin
  pila_vacia := p.tam = 0;
end;
function pila_llena (var p:t_pila):boolean;
begin
  pila_llena := getheapstatus.totalfree < sizeof(t_nodo);
end;
procedure apilar (var p:t_pila ; x:t_dato);
var
  dir:t_punt;
begin
  new(dir);
  dir^.info := x;
  dir^.sig := p.tope;
  p.tope := dir;
  p.tam := p.tam + 1;
end;
procedure desapilar (var p:t_pila ; var x:t_dato);
var
  dir:t_punt;
begin
  x:= p.tope^.info;
  dir:=p.tope;
  p.tope := dir^.sig;
  dispose(dir);
  p.tam := p.tam - 1;
end;
end.


