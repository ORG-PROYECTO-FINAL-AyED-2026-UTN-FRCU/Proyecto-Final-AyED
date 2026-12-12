unit Menu_Polizas;
interface
uses
  ARCHIVO_POLIZAS,archivo_clientes,validaciones,u_clientes,u_polizas,crt,u_arbol,gestion_experiencia_usuario,unit_pila_pol;
const
  ruta_polizas='arch_polizas.dat';
procedure menu_poliza (var arch_polizas:t_archivo_polizas;var arch_clientes:t_archivo_clientes;var arbol_poliza_patente,arbol_clientes_dni:T_PUNT_ARBOL);
procedure menu_poliza_encontrado (var arch_polizas:t_archivo_polizas;var arch_clientes:t_archivo_clientes; var pos_poliza,pos_cliente:longint; var p:t_pila);
procedure menu_poliza_no_encontrado(var arch_polizas:t_archivo_polizas;var arch_clientes:t_archivo_clientes; dni1:string;patente_1:string;var arbol_poliza_patente:T_PUNT_ARBOL ; var p:t_pila;var pos_cliente:longint);
implementation
procedure menu_poliza_encontrado (var arch_polizas:t_archivo_polizas;var arch_clientes:t_archivo_clientes; var pos_poliza,pos_cliente:longint; var p:t_pila);
var
  registro_polizas : t_reg_polizas;
  VC,confirmar:boolean;
  respuesta:char;
  campo:char;
  reg_arbol:T_DATO_ARBOL;
  reg_clientes:t_reg_clientes;
  tam_archivo_p:cardinal;

begin
  campo:=' ';
  clrscr;
  leer_dato_pol(arch_polizas,pos_poliza,registro_polizas);
  mostrar_registro_pol(registro_polizas);
  vc:=false;
  while vc=false do
    begin
      gotoxy(35,22);
      writeln('0: VOLVER');
      gotoxy(35,23);
      if registro_polizas.estado = true then
        begin
          writeln('1: DAR DE BAJA');
          gotoxy(35,24);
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
            clrscr;
            leer_dato(arch_clientes,pos_cliente,reg_clientes);
            alta_baja_poliza_encontrada(arch_polizas,arch_clientes,registro_polizas,reg_clientes,pos_cliente,pos_poliza,p);
           end;
      '2':
        begin
             if registro_polizas.estado = true then
               begin
                 vc:=true;
                 clrscr;
                 modificar_registro_pol(registro_polizas,campo,p);
                 confirmar_pol(registro_polizas,confirmar,p);
                 if confirmar then
                   guardar_registro_pol(arch_polizas,pos_poliza,registro_polizas);
                 end
            else
               begin
                 mensaje_opcion_invalida_con_clrscr(35,10);
                 mostrar_registro_pol(registro_polizas);
               end;
      end;
      else
        begin
        mensaje_opcion_invalida_con_clrscr(35,10);
        mostrar_registro_pol(registro_polizas);
        end;
    end;
end;
end;
procedure menu_poliza_encontrado_distinto_dni(var arch_polizas:t_archivo_polizas;var arch_clientes:t_archivo_clientes; var pos_poliza,pos_cliente:longint; var p:t_pila);
var
  registro_polizas : t_reg_polizas;
  VC,confirmar:boolean;
  respuesta:char;
  campo:char;
  reg_arbol:T_DATO_ARBOL;
  reg_clientes:t_reg_clientes;
  tam_archivo_p:cardinal;
begin
  campo:=' ';
  clrscr;
  textbackground(green);
  gotoxy(35,5);
  writeln('VEHICULO ENCONTRADO EN EL SISTEMA');
  normvideo;
  leer_dato(arch_clientes,pos_cliente,reg_clientes);
  leer_dato_pol(arch_polizas,pos_poliza,registro_polizas);
  registro_polizas.dni:=reg_clientes.dni;
  vc:=false;
  while vc=false do
    begin
    mostrar_registro_pol(registro_polizas);
      gotoxy(35,25);
      writeln('0: VOLVER');
      gotoxy(35,26);
        begin
          writeln('1: DAR DE ALTA');
          //gotoxy(35,27);
          //writeln('2: MODIFICAR');
        end;
      respuesta:=readkey;
      case respuesta of
          '0': begin
                 vc:=True;
                 clrscr;
               end;
          '1': begin
                vc:=True;
                tam_archivo_p:=filesize(arch_polizas);;
                clrscr;
                alta_baja_poliza_encontrada(arch_polizas,arch_clientes,registro_polizas,reg_clientes,pos_cliente,pos_poliza,p);
               end;
          //'2':
          //  begin
          //      clrscr;
          //      modificar_registro_pol(registro_polizas,campo,p);
          //      confirmar_pol(registro_polizas,confirmar,p);                       //creo que no es necesario, por que una vez que la das  de alta te deja modificar
          //      clrscr;                                                            //esto lo pense para modificarla antes de darla de alta, pero en caso de querer modificar
                                                                                     //se puede modificar una vez que entras a la parte de dar de alta, cuando te pide la confirmacion
          //  end;

            else
              mensaje_opcion_invalida_con_clrscr(35,10);
        end;
    end;
end;
{MENU NO ENCONTRADO}
procedure menu_poliza_no_encontrado(var arch_polizas:t_archivo_polizas;var arch_clientes:t_archivo_clientes; dni1:string;patente_1:string;var arbol_poliza_patente:T_PUNT_ARBOL ; var p:t_pila;var pos_cliente:longint);
var
  registro_polizas:t_reg_polizas;
  VC,confirmar:boolean;
  respuesta:char;
  pos:integer;
dato_arbol1:t_dato_arbol;
reg_clientes:t_reg_clientes;
begin
  vc:=false;
  while vc=false do
  begin
    clrscr;
    gotoxy(35,10);
    writeln('0:SALIR');
    gotoxy(35,11);
    writeln('1:DAR DE ALTA');
    respuesta:=readkey;
    if respuesta='0' then
      vc:=true
      else
        if respuesta ='1' then
          begin
            vc:=true;
            clrscr;
            pos:=filesize(arch_polizas);
            carga_registro_pol(registro_polizas,dni1,patente_1,pos);
            clrscr;
            mostrar_registro_pol(registro_polizas);
            Confirmar_pol(registro_polizas,confirmar,p);
            if confirmar then
              begin
                 guardar_registro_pol(arch_polizas,pos,registro_polizas);
                 dato_arbol1.clave:=registro_polizas.patente;
                 dato_arbol1.pos_arch:=pos;
                 Agregar(arbol_poliza_patente,dato_arbol1);
                 leer_dato(arch_clientes,pos_cliente,reg_clientes);
                 inc(reg_clientes.cant_polizas_activas);
                 guardar_registro(arch_clientes,pos_cliente,reg_clientes);
              end;
          end
        else
          mensaje_opcion_invalida_con_clrscr(35,10);
  end;
end;

procedure menu_patente(var arch_polizas:t_archivo_polizas;var arch_clientes:t_archivo_clientes; dni:string; pos_cliente:longint;var arbol_poliza_patente:T_PUNT_ARBOL);
var
  patente:string;
  es_valido,enc_activo:boolean;
  aux:t_reg_polizas;
  p:t_pila;
  pos_poliza:longint;
  tam_antes:longint;
  dato:T_DATO_ARBOL;
begin
  crear_pila(p);
  mensaje_cliente_encontrado;
  ingresar_validar_patente(patente);
  busqueda_patente(arch_polizas,patente,pos_poliza,enc_activo);
  if pos_poliza <> -1 then
    begin
      tam_antes:=filesize(arch_polizas);
      leer_dato_pol(arch_polizas,pos_poliza,aux);
      if (aux.dni = dni) then
        menu_poliza_encontrado(arch_polizas,arch_clientes,pos_poliza,pos_cliente,p)
        else
          if not(enc_activo) then
             menu_poliza_encontrado_distinto_dni(arch_polizas,arch_clientes,pos_poliza,pos_cliente,p)
      else
        begin
          textbackground(red);
          gotoxy(34,16);
          write('La patente ingresada anteriormente ya se encuentra vigente con otro DNI');
          readkey;
          normvideo;
          clrscr;
        end;
      if filesize(arch_polizas) > tam_antes then     //actualiza el arbol de patentes
        begin
          dato.clave:=patente;
          dato.pos_arch:=pos_poliza;
          suprime(arbol_poliza_patente,dato);
          dato.pos_arch:=tam_antes;
          Agregar(arbol_poliza_patente,dato);
        end;
    end
  else
    menu_poliza_no_encontrado(arch_polizas,arch_clientes,dni,patente,arbol_poliza_patente,p,pos_cliente);
end;
{MENU POLIZA PRINCIPAL}
procedure menu_poliza (var arch_polizas:t_archivo_polizas; var arch_clientes:t_archivo_clientes;var arbol_poliza_patente,arbol_clientes_dni:T_PUNT_ARBOL);
var
  res:char;
  dni:string;
  patente:String;
  es_valido_dni,es_valido_Patente,enc:boolean;
  pos:longint;
  aux:t_reg_clientes;
  dato_arbol:T_DATO_ARBOL;
begin
ingresar_dni_opciones(dni,es_valido_dni,res);
if es_valido_dni = True then                    // este if filtra si el usuario ingreso 0 (volver) ya que si ingreso un 1, el procedimiento ingresar_dni se va a repetir hasta que ingrese uno valido
  begin
    preorden(arbol_clientes_dni,dni,enc,dato_arbol);
    if not(enc) then
      begin
        textbackground(red);
        gotoxy(35,15);
        writeln('CLIENTE NO ENCONTRADO. DAR DE ALTA');
        readkey();
        normvideo;
      end
    else
      begin
        leer_dato(arch_clientes,dato_arbol.pos_arch,aux);
        if aux.estado = False then
          begin
            textbackground(red);
            gotoxy(35,15);
            writeln('ESTADO DEL CLIENTE: INACTIVO. DAR DE ALTA');
            readkey();
            normvideo;
          end
        else
          menu_patente(arch_polizas,arch_clientes,dni,dato_arbol.pos_arch,arbol_poliza_patente);
      end;
  end;
end;
end.

