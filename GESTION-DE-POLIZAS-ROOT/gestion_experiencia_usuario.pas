unit Gestion_experiencia_usuario;
{$codepage UTF8}
interface
uses
  crt,archivo_clientes;
procedure mensaje_cliente_encontrado;
procedure mensaje_cliente_no_encontrado;
procedure mensaje_datos_descartados;
procedure mensaje_datos_modificados;
procedure mensaje_opcion_invalida_con_clrscr(x,y:byte);
procedure mensaje_opcion_invalida_sin_clrscr(x,y:byte);
procedure mensaje_entrada_invalida_sin_clrscr (x,y:byte);
procedure mensaje_continuar_menu;
procedure mensaje_y_cambio_estado_cliente (var r:t_reg_clientes);
procedure mostrar_estado_cliente (estado:boolean);
procedure mensaje_poliza_no_encontrada;
procedure mensaje_patente_no_encontrada;
implementation
procedure mensaje_cliente_encontrado;
begin
  clrscr;
  textbackground(Green);
  gotoxy(35,6);
  write('CLIENTE ENCONTRADO CORRECTAMENTE');
  normVideo;
end;
procedure mensaje_cliente_no_encontrado;
begin
  clrscr;
  textbackground(red);
  gotoxy(47,15);
  write('CLIENTE NO ENCONTRADO');
  normVideo;
end;
procedure mensaje_datos_descartados;
begin
  clrscr;
  textbackground(green);
  gotoxy(40,16);
  write('SE HAN DESCARTADO LOS DATOS');
  readkey;
  normvideo;
  clrscr;
end;
procedure mensaje_datos_modificados;
begin
  clrscr;
  textbackground(green);
  gotoxy(35,16);
  write('DATOS MODIFICADOS CORRECTAMENTE. PULSE UNA TECLA PARA CONTINUAR');
  readkey;
  normvideo;
  clrscr;
end;
procedure mensaje_opcion_invalida_con_clrscr(x,y:byte);
begin
  clrscr;
  gotoxy(x,y);
  textbackground(red);
  writeln('OPCION SELECCIONADA INVALIDA. PULSE UNA TECLA PARA VOLVER.');
  readkey();
  normVideo;
  CLRSCR;
end;
procedure mensaje_opcion_invalida_sin_clrscr(x,y:byte);
begin
    textbackground(red);
    gotoxy(x,y);
    writeln('OPCION SELECCIONADA INVALIDA. PULSE UNA TECLA PARA VOLVER A INGRESAR.');
    readkey();
    normvideo;
    gotoxy(x,y);
    writeln('                                                                        ');
end;
procedure mensaje_entrada_invalida_sin_clrscr (x,y:byte);
begin
  gotoxy(x,y);
  TextBackground(red);
  write('ERROR, ENTRADA INVALIDA.  PULSE UNA TECLA PARA VOLVER A INGRESAR');
  readkey();
  normvideo;
  gotoxy(x,y);
  write('                                                                    '); //limpia esa linea
end;
procedure mensaje_continuar_menu;
  begin
    clrscr;
    textbackground(Blue);
    gotoxy(35,10);
    writeln('PRESIONE UNA TECLA PARA MOSTRAR NUEVAMENTE EL MENU');
    readkey;
    normvideo;
  end;
procedure mensaje_y_cambio_estado_cliente (var r:t_reg_clientes);
begin
  clrscr;
  textbackground(green);
  gotoxy(30,14);
  if r.estado = true then
    begin
      r.estado:=False;
      writeln('CLIENTE DADO DE BAJA CORRECTAMENTE. PULSE UNA TECLA PARA CONTINUAR');
      readkey;
    end
  else
    begin
      r.estado:=True;
      writeln('CLIENTE DADO DE ALTA CORRECTAMENTE. PULSE UNA TECLA PARA CONTINUAR');
      readkey;
    end;
  normvideo;
end;
procedure mostrar_estado_cliente (estado:boolean);
begin
  gotoxy(35,15);
  if estado = true then
    begin
      write('Estado: ');
      textcolor(green);
      write('ACTIVO');
    end
  else
    begin
      write('Estado: ');
      textcolor(red);
      writeln('INACTIVO');
    end;
  normvideo;
end;
procedure mensaje_poliza_no_encontrada;
begin
  clrscr;
  textbackground(green);
  gotoxy(35,16);
  write('LA POLIZA INGRESADA NO SE ENCUENTRA EN EL SISTEMA');
  readkey;
  normvideo;
  clrscr;
end;
procedure mensaje_patente_no_encontrada;
begin
  clrscr;
  textbackground(green);
  gotoxy(35,16);
  write('LA PATENTE INGRESADA NO SE ENCUENTRA EN EL SISTEMA');
  readkey;
  normvideo;
  clrscr;
end;
end.

