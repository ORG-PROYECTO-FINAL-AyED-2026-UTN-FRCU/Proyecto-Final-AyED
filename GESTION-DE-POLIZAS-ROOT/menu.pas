unit menu;
{$codepage UTF8}
interface
  uses
    archivo_clientes,archivo_polizas, u_clientes,validaciones, menu_polizas,u_polizas,crt,listados,u_arbol,u_estadisticas,gestion_experiencia_usuario,unit_pila,sysutils;

  procedure menu_principal;
implementation
procedure menu_Cliente_no_encontrado(var arch_clientes:t_archivo_clientes;dni1:string;var arbol,arbol_clientes_dni:T_PUNT_ARBOL; var p:t_pila);
var
  registro_clientes:t_reg_clientes;
  VC,confirmar:boolean;
  respuesta:char;
  pos:integer;
  aux_arbol,aux_arbol_dni:t_dato_arbol;
begin
  vc:=false;
  while vc=false do
  begin
    clrscr;
    gotoxy(35,8);
    writeln('0:SALIR');
    gotoxy(35,9);
    writeln('1:DAR DE ALTA');
    respuesta:=readkey;
    if respuesta='0' then
      vc:=true
      else
        if respuesta ='1' then
          begin
            vc:=true;
            clrscr;
            pos:=filesize(arch_clientes);
            carga_registro(registro_clientes,dni1);
            confirmar_clientes(registro_clientes,confirmar,p);
            if confirmar then
              begin
                   guardar_registro(arch_clientes,pos,registro_clientes);
                   aux_arbol.clave:=UpperCase(registro_clientes.apellido+registro_clientes.nombres);
                   aux_arbol.pos_arch:=pos;
                   AGREGAR(arbol,aux_arbol);
                   aux_arbol_dni.clave:=registro_clientes.dni;
                   aux_arbol_dni.pos_arch:=pos;
                   AGREGAR(arbol_clientes_dni,aux_arbol_dni);
              end;
          end
        else
          mensaje_opcion_invalida_con_clrscr(35,10);
  end;
end;
procedure menu_cliente_encontrado (var arch_clientes:t_archivo_clientes ;var arch_polizas:t_archivo_polizas ; dni1:string; var pos:word;var arbol_clientes_apynom:T_PUNT_ARBOL ; var p:t_pila);
var
  registro_clientes : t_reg_clientes;
  VC,confirmar:boolean;
  respuesta:char;
  campo:char;
  dato_arbol:T_DATO_ARBOL;
begin
  campo:=' ';
  mensaje_cliente_encontrado;
  leer_dato(arch_clientes,pos,registro_clientes);
  mostrar_registro(registro_clientes);
  textbackground(Blue);
  gotoxy(35,18);
  writeln('PRESIONE UNA TECLA PARA CONTINUAR');
  readkey;
  normvideo;
  clrscr;
  vc:=false;
  while vc=false do
    begin
      gotoxy(35,8);
      writeln('0: VOLVER');
      gotoxy(35,9);
      if registro_clientes.estado = true then
        begin
          writeln('1: DAR DE BAJA');
          gotoxy(35,10);
          writeln('2: MODIFICAR');
        end
      else
        writeln('1: DAR DE ALTA');
      respuesta:=readkey;
      case respuesta of
      '0': begin
             vc:=True;
             clrscr;
           end;
      '1': begin
            vc:=True;
            mensaje_y_cambio_estado_cliente(registro_clientes);
            dar_baja_polizas_de_un_cliente(arch_polizas,dni1);
            guardar_registro(arch_clientes,pos,registro_clientes);
           end;
      '2': begin
             if registro_clientes.estado = true then
               begin
                 vc:=true;
                 clrscr;
                 dato_arbol.clave:=UpperCase(registro_clientes.apellido+registro_clientes.nombres);
                 dato_arbol.pos_arch:=pos;
                 modificar_reg_confirmacion(registro_clientes,campo,p);
                 confirmar_clientes(registro_clientes,confirmar,p);
                 if confirmar then
                   begin
                     guardar_registro(arch_clientes,pos,registro_clientes);
                     suprime(arbol_clientes_apynom,dato_arbol);
                     dato_arbol.clave:=UpperCase(registro_clientes.apellido+registro_clientes.nombres);
                     dato_arbol.pos_arch:=pos;
                     AGREGAR(arbol_clientes_apynom,dato_arbol);
                   end;
               end
             else
              mensaje_opcion_invalida_con_clrscr(35,10);
           end;
      else
        mensaje_opcion_invalida_con_clrscr(35,10);
      end;
    end;
end;
procedure menu_clientes (var arch_clientes:t_archivo_clientes; var arch_polizas:t_Archivo_polizas ;var arbol,arbol_clientes_dni:T_PUNT_ARBOL);
var
  res:char;
  dni:string;
  es_valido,enc : boolean;
  pos:T_DATO_ARBOL;
  p:t_pila;
begin
    crear_pila(p);
    ingresar_dni_opciones(dni,es_valido,res);
  if (es_valido = True) and (res <> '0') then
    begin
      PREORDEN(arbol_clientes_dni,dni,enc,pos);
      //busqueda_dni(arch_clientes,dni,pos);    //abria q borrar el procedimiento
      if not(enc) then
        menu_Cliente_no_encontrado(arch_clientes,dni,arbol,arbol_clientes_dni,p)
      else
        menu_cliente_encontrado(arch_clientes,arch_polizas,dni,pos.pos_arch,arbol,p);
    end;
end;
procedure menu_principal;
var
  arch_clientes:t_archivo_clientes;
  arch_polizas:t_archivo_polizas;
  arbol_clientes,arbol_clientes_dni,arbol_polizas_patente:T_PUNT_ARBOL;
// ARBOL_DNI, ARBOL_NOM:T_PUNT;
  opcion:char;

begin
  abrir_crear(arch_clientes);
  abrir_crear_pol(arch_polizas);

  CREAR_ARBOL(arbol_clientes);                           // arbol 1: ordena por apynom, arbol
  CREAR_ARBOL(arbol_clientes_dni);                       //arbol 2: ordena por dni;
  CREAR_ARBOL(arbol_polizas_patente);                    // arbol 3: ordena por patente, para el listado 4;

  CARGAR_ARBOL_CLIENTES(arbol_clientes,arch_clientes);
  CARGAR_ARBOL_CLIENTES_DNI(arbol_clientes_dni,arch_clientes);
  CARGAR_ARBOL_POLIZAS_PATENTE(arbol_polizas_patente,arch_polizas);
//GENERAR ARBOLES
repeat
  clrscr;
  gotoxy(35,8);
  writeln('1- GESTION DE CLIENTES ');
  gotoxy(35,10);
  writeln('2- GESTION DE POLIZAS ');
  gotoxy(35,12);
  writeln('3- LISTADOS ');
  gotoxy(35,14);
  writeln('4- ESTADISTICAS ');
  gotoxy(35,16);
  writeln('0- SALIR ');
  gotoxy(35,18);
  write('INGRESE OPCION: ');
  opcion:=readkey;

    case opcion of
    '0': ;
    '1': menu_clientes(arch_clientes,arch_polizas,arbol_clientes,arbol_clientes_dni);
    '2': menu_poliza(arch_polizas,arch_clientes,arbol_polizas_patente,arbol_clientes_dni);
    '3': menu_listados(arch_clientes , arch_polizas,arbol_clientes,arbol_clientes_dni,arbol_polizas_patente);
    '4':menu_estadistica(arch_polizas,arch_clientes);
    else
      mensaje_opcion_invalida_con_clrscr(35,10);
    end;
until opcion = '0';
end;
end.

