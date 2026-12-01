unit lista_soc_dinamica;



interface
uses u_polizas,archivo_polizas,validaciones;
type
  t_dato=t_reg_polizas;
  t_puntero=^t_nodo;
  t_nodo=record
    info:t_dato;
    siguiente:t_puntero;
  end;
  t_lista=record
    cab:t_puntero;
    act:t_puntero;
    tam:word;
  end;
  procedure crear_lista(var l:t_lista);
  procedure primero(var l:t_lista);
  procedure siguiente(var l:t_lista);
  function fin(var l:t_lista):boolean;
  procedure cargar_soc(var l:t_lista;x:t_dato);
  procedure recuperar_soc(var l:t_lista;var x:t_dato);



implementation
procedure crear_lista(var l:t_lista);
           begin
             l.cab:=nil;
             l.tam:=0;;
           end;
procedure primero(var l:t_lista);
          begin
            l.act:=l.cab;
          end;
procedure siguiente(var l:t_lista);
          begin
            l.act:=l.act^.siguiente;
          end;
function fin(var l:t_lista):boolean;
         begin
           fin:=l.act=nil;
         end;
procedure recuperar_soc(var l:t_lista;var x:t_dato);
          begin
              x:=l.act^.info;
            end;
procedure cargar_soc(var l:t_lista;x:t_dato);
          var
          dir,ant:t_puntero;
          begin
            new(dir);
            dir^.info:=x;
            if (l.cab=nil) then
               begin
                 dir^.siguiente:=l.cab;
                 l.cab:=dir;
               end
            else
            if EsFechaMayor_o_igual(l.cab^.info.vigencia_desde,x.vigencia_desde) then
               begin
                 dir^.siguiente:=l.cab;
                 l.cab:=dir;
               end
            else
                begin
                    ant:=l.cab;
                    l.act:=l.cab^.siguiente;
                    if l.act = nil then
                      begin
                        dir^.siguiente:=ant^.siguiente;
                        ant^.siguiente:=dir;
                      end
                    else
                      begin
                        while (l.act<>nil) and not(esfechamayor_o_igual(l.act^.info.vigencia_desde,x.vigencia_desde)) do
                          begin
                              ant:=l.act;
                              l.act:=l.act^.siguiente;
                          end;
                        dir^.siguiente:=ant^.siguiente;
                        ant^.siguiente:=dir;
                      end;
                end;
                inc(l.tam);
          end;

end.

