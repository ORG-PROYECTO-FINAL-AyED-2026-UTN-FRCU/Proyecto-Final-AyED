unit u_polizas;
interface
{$codepage UTF8}
uses
  Classes, SysUtils,ARCHIVO_POLIZAS,validaciones,crt,TABLAS_PROYECTO_FINAL, u_clientes,gestion_experiencia_usuario,unit_pila_pol,ARCHIVO_CLIENTES;
const
  ruta_polizas='arch_polizas.dat';
procedure abrir_crear_pol (var a:t_archivo_polizas);
procedure leer_dato_pol (var a:t_archivo_polizas ; pos:word ; var dato:t_reg_polizas);
procedure guardar_registro_pol (var a:t_archivo_polizas ; pos:cardinal ; registro:t_reg_polizas);
procedure mostrar_registro_pol (r:t_reg_polizas);
procedure carga_registro_pol (var r:t_reg_polizas ; dni_1:string;Patente_1:string;pos:integer);
procedure campo_valido_pol(var campo:char);
procedure menu_chevy(var modelo:shortstring);
procedure menu_ford(var modelo:shortstring);
procedure menu_fiat(var modelo:shortstring);
procedure menu_renault(var modelo:shortstring);
procedure menu_vw(var modelo:shortstring);
procedure ingresar_marca_modelo(var marca,modelo:shortstring);
procedure ingresar_ano (var ano:cardinal);
procedure ingreso_automatico_vig_hasta(var fecha_hasta,fecha_desde:reg_fecha1);
procedure ingresar_validar_fecha_carga(VAR fecha_carga:reg_fecha1;vigencia_desde:reg_fecha1; ano_vehiculo:cardinal);
procedure ingresar_validar_FVD( fecha_carga:reg_fecha1;VAR vigencia_desde:reg_fecha1; ano_vehiculo:cardinal);
procedure ingresar_validar_fecha_completo_pol(var reg: reg_fecha1; opc: BYTE; opc_mostrar:byte; ano_vehiculo:word);
procedure ingresar_validar_patente(var patente:string);
procedure ingresar_validar_poliza(var poliza:string);
procedure ingresar_cobertura (var COBERTURA:shortstring);
procedure busqueda_patente (var a: t_archivo_polizas; patente_buscada:string; var pos: longint;var enc_activo:boolean);
procedure busqueda_poliza (var a: t_archivo_polizas; poliza:integer; var pos: longint;var enc:boolean);
procedure calcular_valores_pol (var r:t_reg_polizas);
procedure Confirmar_pol(var r:t_reg_polizas; var confirmar:boolean;var p:t_pila);
procedure modificar_registro_pol (var Reg: t_reg_polizas; campo: char ; var p:t_pila);
procedure dar_baja_polizas_de_un_cliente (var a:t_archivo_polizas ; dni:string);
procedure alta_baja_poliza_encontrada(var arch_polizas:t_archivo_polizas;var arch_clientes:t_archivo_clientes ;var registro_polizas:t_reg_polizas;var reg_clientes:t_reg_clientes;pos_cliente,pos_poliza:cardinal;var p:t_pila);
implementation
Procedure abrir_crear_pol(var a:t_archivo_polizas);
begin
  assign(a,ruta_polizas);
  {$I-}
  Reset(a);
  {$I+}
  if IOResult <> 0 then
    ReWrite(a);
end;
procedure leer_dato_pol (var a:t_archivo_polizas ; pos:word ; var dato:t_reg_polizas);
begin
  seek(a,pos);
  read(a,dato);
end;
procedure guardar_registro_pol (var a:t_archivo_polizas ; pos:cardinal ; registro:t_reg_polizas);
begin
  seek(a,pos);
  write(a,registro);
end;
procedure mostrar_registro_pol (r:t_reg_polizas);
begin
  with r do
    begin
      gotoxy(35,8);
      writeln('Poliza: ', numero_poliza);
      gotoxy(35,9);
      writeln('DNI: ', dni);
      gotoxy(35,10);
      writeln('Marca: ', marca);
      gotoxy(35,11);
      writeln('Modelo: ', modelo);
      gotoxy(35,12);
      writeln('Fecha carga: ', fecha_carga.dia,'/', fecha_carga.mes,'/',fecha_carga.ano);
      gotoxy(35,13);
      writeln('Año del vehiculo: ', Ano_Vehiculo);
      gotoxy(35,14);
      writeln('Patente: ', patente);
      gotoxy(35,15);
      writeln('Suma asegurada: $', Suma_asegurada:0:2);
      gotoxy(35,16);
      writeln('Cobertura: ', cobertura);
      gotoxy(35,17);
      WriteLn('Vigencia desde: ', vigencia_desde.dia,'/',vigencia_desde.mes,'/',vigencia_desde.ano);
      gotoxy(35,18);
      WriteLn('Vigencia hasta: ', vigencia_hasta.dia,'/',vigencia_hasta.mes,'/',vigencia_hasta.ano);
      gotoxy(35,19);
      writeln('Valor de cuota: $', Valor_cuota:0:2);
      gotoxy(35,20);
      if estado = true then
         begin
              write('Estado: ');
              textcolor(green);
              writeln('ACTIVO');
           textcolor(lightgray);
         end
      else
          begin
               write('Estado: ');
               textcolor(red);
               writeln('INACTIVO');
               textcolor(lightgray);
          end;
    end;
end;
procedure carga_registro_pol (var r:t_reg_polizas ; dni_1:string;Patente_1:string;pos:integer);
begin
  with r do
    begin
      dni:=dni_1;
      patente:=patente_1;
      numero_poliza:=pos+1;
      ingresar_marca_modelo(marca,modelo);
      ingresar_ano(ano_vehiculo);
      Ingresar_cobertura(cobertura);
      calcular_valores_pol(r);  //suma asegurada y valor de cuota se calculan aca
      clrscr;
      gotoxy(35,8);
      writeln('Ingrese fecha de carga: ');
      ingresar_validar_fecha_completo_pol(fecha_carga,1,4,ano_vehiculo);
      ingresar_validar_fecha_completo_pol(fecha_carga,2,4,ano_vehiculo);
      ingresar_validar_fecha_completo_pol(fecha_carga,3,4,ano_vehiculo);
      clrscr;
      ingresar_validar_FVD(fecha_carga, vigencia_desde, ano_vehiculo);
      ingreso_automatico_vig_hasta(vigencia_hasta,Vigencia_desde);  //se precarga esto
      estado:=True;
     end;
end;
procedure campo_valido_pol(var campo:char);
var
  valido:boolean;
begin
  valido:=False;
  repeat
    gotoxy(35,10);
    writeln('Ingrese el campo que quiere modificar ');
    gotoxy(35,12);
    writeln('0: Salir');
    gotoxy(35,13);
    writeln('1: Marca y modelo');
    gotoxy(35,14);
    writeln('2: Año del vehiculo');
    gotoxy(35,15);
    writeln('3: Cobertura');
    gotoxy(35,16);
    writeln('4: Fecha Vigencia Desde');
    gotoxy(35,17);
    writeln('5: fecha de carga de la póliza');
    gotoxy(35,18);
    campo:=readkey;
    case lowercase(campo) of
    '1', '2', '3', '4','5','0': valido:=True;
    else
      begin
        textbackground(red);
        gotoxy(35,22);
        writeln('CAMPO INVALIDO; PULSE UNA TECLA PARA VOLVER A INGRESAR. ');
        readkey();
        normVideo;
        clrscr;
      end;
    end;
  until (valido);
end;
procedure menu_chevy(var modelo:shortstring);
var
  es_valido:boolean;
  res:char;
begin
  es_valido:=false;
  repeat
    clrscr;
    gotoxy(35,10);
    write('Modelo del vehiculo (marca CHEVROLET): ');
    gotoxy(35,12);
    write('1: CORSA');
    gotoxy(35,13);
    write('2: SPIN');
    res:=readkey;
    case res of
    '1':
      begin
        modelo:='CORSA';
        es_valido:=True;
      end;
    '2':
      begin
        modelo:='SPIN';
        es_valido:=True;
      end
    else
      begin
        gotoxy(35,18);
        TextBackground(red);
        writeln('OPCION INVALIDA. PULSE UNA TECLA PARA VOLVER A INGRESAR');
        readkey();
        NormVideo;
      end;
    end;
  until es_valido;
end;

procedure menu_ford(var modelo:shortstring);
var
  es_valido:boolean;
  res:char;
begin
  es_valido:=false;
  repeat
    clrscr;
    gotoxy(35,10);
    write('Modelo del vehiculo (marca FORD): ');
    gotoxy(35,12);
    write('1: FIESTA');
    gotoxy(35,13);
    write('2: FOCUS');
    gotoxy(35,14);
    write('3: KA');
    res:=readkey;
    case res of
    '1':
      begin
        modelo:='FIESTA';
        es_valido:=True;
      end;
    '2':
      begin
        modelo:='FOCUS';
        es_valido:=True;
      end;
    '3':
      begin
        modelo:='KA';
        es_valido:=True;
      end
    else
      begin
        gotoxy(35,18);
        TextBackground(red);
        writeln('OPCION INVALIDA. PULSE UNA TECLA PARA VOLVER A INGRESAR');
        readkey();
        NormVideo;
      end;
    end;
  until es_valido;
end;

procedure menu_fiat(var modelo:shortstring);
var
  es_valido:boolean;
  res:char;
begin
  es_valido:=false;
  repeat
    clrscr;
    gotoxy(35,10);
    write('Modelo del vehiculo (marca FIAT): ');
    gotoxy(35,12);
    write('1: SPAZIO');
    res:=readkey;
    case res of
    '1':
      begin
        modelo:='SPAZIO';
        es_valido:=True;
      end
    else
      begin
        gotoxy(35,18);
        TextBackground(red);
        writeln('OPCION INVALIDA. PULSE UNA TECLA PARA VOLVER A INGRESAR');
        readkey();
        NormVideo;
      end;
    end;
  until es_valido;
end;

procedure menu_renault(var modelo:shortstring);
var
  es_valido:boolean;
  res:char;
begin
  es_valido:=false;
  repeat
    clrscr;
    gotoxy(35,10);
    write('Modelo del vehiculo (marca RENAULT): ');
    gotoxy(35,12);
    write('1: KWID');
    res:=readkey;
    case res of
    '1':
      begin
        modelo:='KWID';
        es_valido:=True;
      end
    else
      begin
        gotoxy(35,18);
        TextBackground(red);
        writeln('OPCION INVALIDA. PULSE UNA TECLA PARA VOLVER A INGRESAR');
        readkey();
        NormVideo;
      end;
    end;
  until es_valido;
end;

procedure menu_vw(var modelo:shortstring);
var
  es_valido:boolean;
  res:char;
begin
  es_valido:=false;
  repeat
    clrscr;
    gotoxy(35,10);
    write('Modelo del vehiculo (marca VOLKSWAGEN): ');
    gotoxy(35,12);
    write('1: VENTO');
    gotoxy(35,13);
    write('2: GOLF');
    res:=readkey;
    case res of
    '1':
      begin
        modelo:='VENTO';
        es_valido:=True;
      end;
    '2':
      begin
        modelo:='GOLF';
        es_valido:=True;
      end
    else
      begin
        gotoxy(35,18);
        TextBackground(red);
        writeln('OPCION INVALIDA. PULSE UNA TECLA PARA VOLVER A INGRESAR');
        readkey();
        NormVideo;
      end;
    end;
  until es_valido;
end;
{BUSQUEDA}
procedure busqueda_patente (var a: t_archivo_polizas; patente_buscada:string; var pos: longint;var enc_activo:boolean);
var
  i: cardinal;
  encontrado: boolean;
  leido: t_reg_polizas;
begin
  i := 0;
  pos := -1;
  enc_activo:=false;
  while (i < filesize(a)) and (not enc_activo) do
  begin
    leer_dato_pol(a, i, leido);
    if leido.patente = patente_buscada then
    begin
      pos := i;
      if leido.estado then
        enc_activo:=true
        else
          i:=i+1;
    end
    else
      i := i + 1;
  end;
end;
procedure busqueda_poliza (var a: t_archivo_polizas; poliza:integer; var pos: longint;var enc:boolean);
var
  i: cardinal;
  encontrado: boolean;
  leido: t_reg_polizas;
begin
  encontrado := false;
  i := 0;
  pos := -1;
  while (i < filesize(a)) and not encontrado do
  begin
    leer_dato_pol(a, i, leido);
    if leido.numero_poliza = poliza then
    begin
      encontrado := true;
      pos := i;
    end
    else
      i := i + 1;
  end;
end;
// TRADUCE MARCA, MODELO Y COBERTURA A LOS TIPOS DE LA TABLA Y CALCULA SUMA ASEGURADA Y CUOTA
procedure calcular_valores_pol (var r:t_reg_polizas);
var
  M:T_MATRIZ;
  VP:T_VECTOR_PORCENTAJE;
  ma:T_MARCA;
  mo:T_MODELO;
  ts:T_TIPO_SEGURO;
begin
  CARGAR(M);
  CARGA_PORCENTAJE(VP);
  case r.marca of
    'Chevrolet':  ma:=CHEVROLET;
    'Ford':       ma:=FORD;
    'Fiat':       ma:=FIAT;
    'Renault':    ma:=RENAULT;
    'Volkswagen': ma:=VW;
  end;
  case r.modelo of
    'CORSA':  mo:=CORSA;
    'SPIN':   mo:=SPIN;
    'FIESTA': mo:=FIESTA;
    'FOCUS':  mo:=FOCUS;
    'KA':     mo:=KA;
    'SPAZIO': mo:=SPAZIO;
    'KWID':   mo:=KWID;
    'VENTO':  mo:=VENTO;
    'GOLF':   mo:=GOLF;
  end;
  case r.cobertura of
    'RC':   ts:=RESP_CIVIL;
    'IRT':  ts:=IRT;
    'IRTP': ts:=IRTPDT;
    'TC':   ts:=TERCERO;
    'TR':   ts:=TODORIESGO;
  end;
  r.suma_asegurada:=M[ma,mo,r.ano_vehiculo];
  r.valor_cuota:=r.suma_asegurada * (VALOR_BASE_PORCENTAJE/100 + VP[ts]);
end;
 procedure ingresar_ano (var ano: cardinal);
var
  es_valido: boolean;
  s: shortstring;
  cod: integer;
  num: longint;
begin
  es_valido:=false;
  repeat
    clrscr;
    gotoxy(35, 10);
    write('Año del vehiculo: ');
    readln(s);

    val(s, num, cod);
    es_valido := (cod = 0) and (length(s) = 4) and (num >= 2020) and (num <= 2026);

    if es_valido then
      ano := cardinal(num)
    else
      begin
        gotoxy(35, 12);
        textbackground(red);
        writeln('AÑO INVALIDO. PULSE UNA TECLA PARA VOLVER A INGRESAR');
        readkey();
        normvideo;
      end;
  until es_valido;
end;


// se precarga la fecha de vigencia hasta para 1 año despues.
procedure ingreso_automatico_vig_hasta(var fecha_hasta,fecha_desde:reg_fecha1);
begin
     fecha_hasta.dia:= Fecha_desde.dia;
     fecha_hasta.mes:= Fecha_desde.mes ;
     fecha_hasta.ano:=Fecha_desde.ano +1; // se le suma 1 para que se venza en un año exacto
end;
procedure ingresar_validar_fecha_carga(VAR fecha_carga:reg_fecha1;vigencia_desde:reg_fecha1; ano_vehiculo:cardinal);
VAR valido:boolean;
begin
     valido:=false;
     repeat
     clrscr;
     gotoxy(35,8);
     writeln('Ingrese la nueva fecha de carga de la póliza: ');
     ingresar_validar_fecha_completo_pol(fecha_carga,1,4,ano_vehiculo);
     ingresar_validar_fecha_completo_pol(fecha_carga,2,4,ano_vehiculo);
     ingresar_validar_fecha_completo_pol(fecha_carga,3,4,ano_vehiculo);
     valido:=EsFechaMayor_o_igual(vigencia_desde,fecha_carga);
     if not valido then
     begin
           TextBackground(red);
           gotoxy(35,15);
           write('ERROR: LA FECHA DE VIGENCIA DESDE ES ANTERIOR A LA FECHA DE CARGA!');
           readkey();
           normvideo;
           gotoxy(35,15);
           write('                                                                                        ');
     end;
     until valido;
end;

procedure ingresar_validar_FVD(fecha_carga:reg_fecha1;VAR vigencia_desde:reg_fecha1; ano_vehiculo:cardinal);
VAR valido:boolean;
begin
     valido:=false;
     repeat
     clrscr;
     gotoxy(35,8);
     writeln('Ingrese fecha de vigencia desde de la póliza: ');
     ingresar_validar_fecha_completo_pol(vigencia_desde,1,4,ano_vehiculo);
     ingresar_validar_fecha_completo_pol(vigencia_desde,2,4,ano_vehiculo);
     ingresar_validar_fecha_completo_pol(vigencia_desde,3,4,ano_vehiculo);
     valido:=EsFechaMayor_o_igual(vigencia_desde,fecha_carga);
     if not valido then
     begin
           TextBackground(red);
           gotoxy(35,15);
           write('ERROR: LA FECHA DE VIGENCIA DESDE ES ANTERIOR A LA FECHA DE CARGA!');
           readkey();
           normvideo;
           gotoxy(35,15);
           write('                                                                                        ');
     end;
     until valido;
end;
procedure ingresar_validar_patente(var patente:string);
begin
  repeat
    gotoxy(30,8);
    write('                                                                                                                                   ');
    gotoxy(30,8);
    write('Ingrese patente formato nuevo o viejo (AB123BB, ABC012) ');
    readln(patente);
    patente:=upcase(patente);
    if not (Validar_formato_patente(patente) or Validar_formato_patente_vieja(patente)) then
      begin
          TextBackground(red);
          gotoxy(35,12);
          writeln('PATENTE INVALIDA. PULSE UNA TECLA PARA VOLVER A INGRESAR');
          readkey();
          NormVideo;
          gotoxy(35,12);
          write('                                                               ');
      end;
  until Validar_formato_patente(patente) or Validar_formato_patente_vieja(patente);
end;
procedure ingresar_validar_poliza(var poliza:string);
var
  control:boolean;
  i,cod:integer;
  num:longint;
begin
  repeat
    control:=true;
    clrscr;
    gotoxy(35,10);
    write('Ingrese un numero de poliza: ');
    readln(poliza);
    if poliza='' then
      control:=false
    else
      for i := 1 to length(poliza) do
          begin
           if (not (poliza[i] in ['0'..'9'])) then
              control := false;
           end;

           if control then
           begin
               val(poliza,num,cod);
               if (cod<>0) or (num<=0) or (num>2000000) then
               Control:=false;
           end;
           if not(control) then
             begin
                TextBackground(red);
                gotoxy(35,12);
                writeln('POLIZA INVALIDA. PULSE UNA TECLA PARA VOLVER A INGRESAR');
                readkey();
                NormVideo;
             end;
  until control=true;
end;
//fecha ingresar validar
procedure ingresar_validar_fecha_completo_pol(var reg: reg_fecha1; opc: BYTE; opc_mostrar:byte; ano_vehiculo:word);        //procedimiento similar a un existente, implementacion de los gotoxy variables;
var
 vc:boolean;
 i:byte;
begin
 vc:=false;
 if opc_mostrar = 1 then
   i:=opc_mostrar+9
 else
   i:=opc_mostrar+5;
   case opc of
     1:
       begin
         repeat
           gotoxy(35,i);
           write('                                                                                                       ');    //limpia esa linea
           gotoxy(35,i);
           write('Dia: ');
           vc:=validar_rango_fecha(reg.dia, 1, 31);
           if not vc then
             begin
               gotoxy(35,i+2);
               TextBackground(red);
               write('ERROR, DIA FUERA DE RANGO. PULSE UNA TECLA PARA VOLVER A INGRESAR');
               readkey();
               normvideo;
               gotoxy(35,i+2);
               write('                                                                      ');  //limpia la linea
             end;
         until vc=True;
       end;
     2:
       begin
         repeat
           gotoxy(35,i+1);
           write('                                                                                                         ');    //limpia esa linea
           gotoxy(35,i+1);
           write('Mes: ');
           vc:=validar_rango_fecha(reg.mes, 1, 12);
           if not vc then
             begin
               gotoxy(35,i+3);                                                             //validar_rango_fecha(reg.ano, 1900, 2049);
               TextBackground(red);
               write('ERROR, MES FUERA DE RANGO PULSE UNA TECLA PARA VOLVER A INGRESAR');
               readkey();
               normvideo;
               gotoxy(35,i+3);
               write('                                                                     ');  //limpia la linea
             end;
           until vc=True;
         end;
     3:
       begin
         repeat
           gotoxy(35,i+2);
           write('                                                                                                          ');    //limpia esa linea
           gotoxy(35,i+2);
           write('Año: ');
           vc:=validar_rango_fecha(reg.ano, ano_vehiculo, 2026); //la poliza no puede ser creada antes que el año del vehiculo
           if not vc then
             begin
               gotoxy(35,i+4);
               TextBackground(red);
               write('ERROR, AÑO FUERA DE RANGO. PULSE UNA TECLA PARA VOLVER A INGRESAR');
               readkey();
               normvideo;
               gotoxy(35,i+4);
               write('                                                                      ');  //limpia la linea
             end;
           until vc=True;
         end;
   end;
end;
procedure ingresar_marca_modelo (var marca,modelo:shortstring);
var
  es_valido:boolean;
  res:char;
begin
  es_valido:=false;
  repeat
    clrscr;
    gotoxy(35,10);
    write('Marca del vehiculo: ');
    gotoxy(35,12);
    write('1: Chevrolet');
    gotoxy(35,13);
    write('2: Ford');
    gotoxy(35,14);
    write('3: Fiat');
    gotoxy(35,15);
    write('4: Renault');
    gotoxy(35,16);
    write('5: Volkswagen');
    res:=readkey;
    case res of
    '1':
      begin
        marca:='Chevrolet';
        es_valido:=True;
        menu_chevy(modelo);
      end;
    '2':
      begin
        marca:='Ford';
        es_valido:=True;
        menu_ford(modelo);
      end;
    '3':
      begin
        marca:='Fiat';
        es_valido:=True;
        menu_fiat(modelo);
      end;
    '4':
      begin
        marca:='Renault';
        es_valido:=True;
        menu_renault(modelo);
      end;
    '5':
      begin
        marca:='Volkswagen';
        es_valido:=True;
        menu_vw(modelo);

      end
    else
      begin
        gotoxy(35,18);
        TextBackground(red);
        writeln('OPCION INVALIDA. PULSE UNA TECLA PARA VOLVER A INGRESAR');
        readkey();
        NormVideo;
      end;
    end;
  until es_valido;
end;
procedure dar_baja_polizas_de_un_cliente (var a:t_archivo_polizas ; dni:string);
var
  i:word;
  aux:t_reg_polizas;
begin
  for i:=0 to filesize(a)-1 do
    begin
      leer_dato_pol(a,i,aux);
      if aux.dni = dni then
        begin
          aux.estado:=false;
          guardar_registro_pol(a,i,aux);
        end;
    end;
end;
procedure ingresar_cobertura (var cobertura:shortstring);
var
  es_valido:boolean;
  res:Char;
begin
  es_valido:=false;
  repeat
    clrscr;
    gotoxy(35,10);
    write('Tipo de cobertura: ');
    gotoxy(35,12);
    write('1: todo riesgo');
    gotoxy(35,13);
    write('2: responsabilidad civil');
    gotoxy(35,14);
    write('3: incendio y robo total');
    gotoxy(35,15);
    write('4: incendio y robo total y parcial');
    gotoxy(35,16);
    write('5: tercero completo');
    res:=readkey;
    case res of
      '1':
        begin
          cobertura:= 'TR';
          es_valido:=True;
        end;
      '2':
        begin
          cobertura:= 'RC';
          es_valido:=True;
        end;
      '3':
        begin
          cobertura:= 'IRT';
          es_valido := True;
        end;
      '4':
        begin
          cobertura:= 'IRTP';
          es_valido := True;
        end;
      '5':
        begin
          cobertura:= 'TC';
          es_valido := True;
        end
      else
        begin
          gotoxy(30,18);
          TextBackground(red);
          writeln('COBERTURA INVALIDA. PULSE UNA TECLA PARA VOLVER A INGRESAR');
          readkey();
          NormVideo;
        end;
    end;
  until es_valido;
end;
procedure modificar_registro_pol (var Reg: t_reg_polizas; campo: char ; var p:t_pila);
var
  marca,modelo,cobertura:shortstring;
  ano:cardinal;
begin
  apilar(p,reg);     //apila el registro antes de modificarlo
  campo_valido_pol(campo);
  clrscr;
   if campo <> '0' then
    begin
    case campo of
    '1': begin
           ingresar_marca_modelo(marca,modelo);;
           reg.marca:=marca;
           reg.modelo:=modelo;
         end;
    '2': begin
           ingresar_ano(ano);
           reg.ano_vehiculo:=ano;
           if ano > reg.vigencia_desde.ano then
             begin
               textcolor(blue);
               gotoxy(9,12);
               write('El año del vehiculo es superior al de poliza. Pulse una tecla para volver a ingresar fecha de vigencia desde');
               normvideo;
               readkey;
               clrscr;
               textcolor(blue);
               gotoxy(40,8);
               write('INGRESE LA NUEVA FECHA DE VIGENCIA DESDE: ');
               normvideo;
                ingresar_validar_FVD(reg.fecha_carga,reg.vigencia_desde,reg.ano_vehiculo);
                ingreso_automatico_vig_hasta(reg.vigencia_hasta,reg.vigencia_desde);
             end;
         end;
    '3':begin
          ingresar_cobertura(cobertura);
          reg.cobertura:=cobertura;
        end;
    '4': begin
         ingresar_validar_FVD(reg.fecha_carga,reg.vigencia_desde,reg.ano_vehiculo);
         ingreso_automatico_vig_hasta(reg.vigencia_hasta,reg.vigencia_desde);
         end;
     '5': begin
           ingresar_validar_fecha_carga(reg.fecha_carga,reg.vigencia_desde,reg.ano_vehiculo);
         end;

    end;
    end;
    calcular_valores_pol(reg);
    clrscr;
    mostrar_registro_pol(reg);
end;
procedure no_confirmar_pol (var r:t_reg_polizas;var vc:boolean ; var p:t_pila);
var
  resp:char;
  campo:char;
  vc_aux,vc2:Boolean;
begin
 vc_aux:=false;
repeat
  vc2:=false; //simplemente sirve como control si la pila esta o no vacia, en cada iteracion se reinicia.
  gotoxy(50,22);
  write('                                   ');
  gotoxy(50,22);
  Writeln('Ingrese una opcion');
  gotoxy(50,23);
  write('                                   ');
  gotoxy(50,23);
  Writeln('0: Salir');
  gotoxy(50,24);
  write('                                   ');
  gotoxy(50,24);
  Write('1: Modificar');
  if not pila_vacia(p) then
    begin
      vc2:=True;
      gotoxy(50,25);
      write('                                   ');
      gotoxy(50,25);
      Write('2: Deshacer cambios');
    end;
  Resp:=readkey;
  Case Resp of
  '0': begin
         vc_aux:=true;
         vc:=true;
         mensaje_datos_descartados;
       end;
  '1':begin
        clrscr;
        modificar_registro_pol(r,campo,p);
        vc_aux:=True;
      end;
  '2':
    begin
      if vc2 = True then
          begin
            clrscr;
            desapilar(p,r);
            mostrar_registro_pol(r);
            vc_aux:=True;
          end
        else
          mensaje_opcion_invalida_sin_clrscr(36,27);
    end
  else
     mensaje_opcion_invalida_sin_clrscr(36,27);
  end;
until vc_aux =true;
end;
procedure Confirmar_pol(var r:t_reg_polizas; var confirmar:boolean; var p:t_pila);
Var resp:char;
    vc:boolean;
begin
   confirmar:=false;
   vc:=false;
repeat
  gotoxy(50,22);
  writeln('¿Desea confirmar datos?');
  gotoxy(50,23);
  writeln('0: no confirmar');
  gotoxy(50,24);
  write('1: confirmar') ;
  resp:=readkey;
  case resp of
    '0':Begin
          no_confirmar_pol(r,vc,p);
        end;
    '1':begin
          vc:=true;
          Confirmar:=true;
          textbackground(green);
          gotoxy(36,26);
          write('DATOS CARGADOS CORRECTAMENTE. PULSE UNA TECLA PARA CONTINUAR') ;
          readkey;
          normvideo;
        end;
    else
        begin
          textbackground(red);
          gotoxy(36,26);
          writeln('OPCION SELECCIONADA INVALIDA. PULSE UNA TECLA PARA VOLVER A INGRESAR.');
          readkey();
          normvideo;
          gotoxy(36,26);
          writeln('                                                                        ');
        end;
  end;
until vc;
end;
procedure alta_baja_poliza_encontrada(var arch_polizas:t_archivo_polizas;var arch_clientes:t_archivo_clientes ;var registro_polizas:t_reg_polizas;var reg_clientes:t_reg_clientes;pos_cliente,pos_poliza:cardinal;var p:t_pila);
     var
         vc,confirmar:boolean;
         resp,resp2,campo:char;
         pos_pol_nueva:longint;
          begin
          pos_pol_nueva:=filesize(arch_polizas); //para crear la poliza nueva
          vc:=false;
            if registro_polizas.estado then
              begin
                dec(reg_clientes.cant_polizas_activas);
                if reg_clientes.cant_polizas_activas=0 then
                  reg_clientes.estado:=false;
                registro_polizas.estado:=False;
                textbackground(green);
                guardar_registro(arch_clientes,pos_cliente,reg_clientes);                   //quedan las posiciones viejas de los archivos, por que se modifica sobre los archivos existentes el campo estado;
                guardar_registro_pol(arch_polizas,pos_poliza,registro_polizas);
                gotoxy(30,14);
                writeln('POLIZA DADA DE BAJA CORRECTAMENTE. PULSE UNA TECLA PARA CONTINUAR');
                readkey;
                NormVideo;
              end
            else
              begin                                                                                    //aca entra si se quiere dar de alta y ya tenemos los datos del vehiculo cargados;
                inc(reg_clientes.cant_polizas_activas);
                registro_polizas.estado:=True;
                registro_polizas.numero_poliza:=pos_pol_nueva+1;
                      begin
                        mostrar_registro_pol(registro_polizas);
                        gotoxy(35,20);
                        writeln('                               ');
                        gotoxy(35,21);
                        write('¿Desea cambiar de cobertura?');
                        gotoxy(35,22);
                        write('1: SI');
                        gotoxy(35,23);
                        writeln('2: NO');
                        resp2:=readkey;
                        if resp2 = '1' then
                          begin
                            Ingresar_cobertura(registro_polizas.cobertura);
                            calcular_valores_pol(registro_polizas);  //suma asegurada y valor de cuota se calculan ac
                          end;
                        gotoxy(40,8);
                        textcolor(blue);
                        write('INGRESE LA NUEVA FECHA DE VIGENCIA DESDE: ');
                        normvideo;
                        ingresar_validar_FVD(registro_polizas.fecha_carga,registro_polizas.vigencia_desde,registro_polizas.ano_vehiculo);
                        ingreso_automatico_vig_hasta(registro_polizas.vigencia_hasta,registro_polizas.vigencia_desde);
                        clrscr;
                        mostrar_registro_pol(registro_polizas);
                        confirmar_pol(registro_polizas,confirmar,p);
                        if confirmar then
                          begin
                           guardar_registro_pol(arch_polizas,pos_pol_nueva,registro_polizas);
                           guardar_registro(arch_clientes,pos_cliente,reg_clientes);
                          end;
                        vc:=true;
                        end;
              end;
              clrscr;
          end;
end.

