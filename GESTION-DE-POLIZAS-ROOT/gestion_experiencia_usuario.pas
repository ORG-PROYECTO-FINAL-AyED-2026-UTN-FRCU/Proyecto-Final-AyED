unit Gestion_experiencia_usuario;
{$codepage UTF8}
interface
uses
  crt;
procedure mensaje_continuar_menu;
procedure mensaje_opcion_invalida;
procedure mensaje_datos_modificados;
procedure mensaje_datos_descartados;
procedure mensaje_cliente_encontrado;
procedure mensaje_cliente_no_encontrado;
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
procedure mensaje_opcion_invalida;
begin
  clrscr;
  gotoxy(35,10);
  textbackground(red);
  writeln('OPCION SELECCIONADA INVALIDA. PULSE UNA TECLA PARA VOLVER.');
  readkey();
  normVideo;
  CLRSCR;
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
end.

