unit Archivo_texto;

interface
uses
  archivo_polizas,sysutils,crt;
const
  ruta_base = 'Archivo polizas para imprimir\';
procedure imprimir_poliza (var arch_txt: Text; r: t_reg_polizas; nombre, apellido: string);
implementation
procedure crear_abrir_txt(var arch_txt: Text; num_poliza: cardinal);
var
  ruta_completa: String;
begin
  ruta_completa := ruta_base + 'poliza_' + IntToStr(num_poliza) + '.txt';
  AssignFile(arch_txt, ruta_completa);
  Rewrite(arch_txt);
end;
procedure escribir_poliza_txt(var arch_txt: Text; r: t_reg_polizas; nombre, apellido: string);
begin
  with r do
  begin
    Writeln(arch_txt, '==================================================');
    Writeln(arch_txt, '              COMPROBANTE DE POLIZA               ');
    Writeln(arch_txt, '==================================================');
    Writeln(arch_txt, 'Poliza           : ', numero_poliza);
    Writeln(arch_txt, 'DNI              : ', dni);
    Writeln(arch_txt, 'Nombre           : ', nombre);
    Writeln(arch_txt, 'Apellido         : ', apellido);
    Writeln(arch_txt, 'Marca            : ', marca);
    Writeln(arch_txt, 'Modelo           : ', modelo);
    Writeln(arch_txt, 'Ano del vehiculo: ', Ano_Vehiculo);
    Writeln(arch_txt, 'Fecha de carga   : ', fecha_carga.dia, '/', fecha_carga.mes, '/', fecha_carga.ano);
    Writeln(arch_txt, 'Patente          : ', patente);
    Writeln(arch_txt, 'Suma asegurada   : $', Suma_asegurada:0:2);
    Writeln(arch_txt, 'Cobertura        : ', cobertura);
    Writeln(arch_txt, 'Vigencia desde   : ', vigencia_desde.dia, '/', vigencia_desde.mes, '/', vigencia_desde.ano);
    Writeln(arch_txt, 'Vigencia hasta   : ', vigencia_hasta.dia, '/', vigencia_hasta.mes, '/', vigencia_hasta.ano);
    Writeln(arch_txt, 'Valor de cuota   : $', Valor_cuota:0:2);
    if estado = true then
      Writeln(arch_txt, 'Estado           : ACTIVO')
    else
      Writeln(arch_txt, 'Estado           : INACTIVO');
    Writeln(arch_txt, '==================================================');
  end;
end;
procedure cerrar_txt(var arch_txt: Text);
begin
  Close(arch_txt);
end;
procedure imprimir_poliza (var arch_txt: Text; r: t_reg_polizas; nombre, apellido: string);
begin
  crear_abrir_txt(arch_txt,r.numero_poliza);
  escribir_poliza_txt(arch_txt,r,nombre,apellido);
  gotoxy(35,28);
  textcolor(green);
  writeln('Poliza impresa con exito. Presione una tecla para continuar');
  readkey;
  normvideo;
  cerrar_txt(arch_txt);
end;

end.

