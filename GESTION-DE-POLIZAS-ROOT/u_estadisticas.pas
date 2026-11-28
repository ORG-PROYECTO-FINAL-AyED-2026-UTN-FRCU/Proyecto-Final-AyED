unit u_estadisticas;
{$codepage UTF8}
interface
uses
    crt,ARCHIVO_POLIZAS,ARCHIVO_CLIENTES,u_clientes,u_polizas,SysUtils,listados,validaciones;
//encabezados formales de procedimientos
procedure ingresar_validar_fecha_completo_2(var reg:reg_fecha; opc:BYTE; opc_mostrar:byte);  // CAMBIAR
procedure menu_estadistica(var Ap:t_archivo_polizas;var a:t_archivo_clientes);


implementation
 procedure ingresar_validar_fecha_completo_2(var reg: reg_fecha; opc: BYTE; opc_mostrar:byte);        //procedimiento similar a un existente, implementacion de los gotoxy variables;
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
               write('ERROR. PULSE UNA TECLA PARA VOLVER A INGRESAR');
               readkey();
               normvideo;
               gotoxy(35,i+2);
               write('                                                   ');  //limpia la linea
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
               write('ERROR. PULSE UNA TECLA PARA VOLVER A INGRESAR');
               readkey();
               normvideo;
               gotoxy(35,i+3);
               write('                                                   ');  //limpia la linea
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
           vc:=validar_rango_fecha(reg.ano, 1900, 2049);
           if not vc then
             begin
               gotoxy(35,i+4);
               TextBackground(red);
               write('ERROR. PULSE UNA TECLA PARA VOLVER A INGRESAR');
               readkey();
               normvideo;
               gotoxy(35,i+4);
               write('                                                   ');  //limpia la linea
             end;
           until vc=True;
         end;
   end;
end;

//AQUI SE ENCUENTRAN LOS PROCEDIMIENTOS Y FUNCIONES RELACIONADAS A ESTADISTICAS (1).
procedure busqueda_polizas_entre_fechas(var ap:t_archivo_polizas;reg_fecha_d,reg_fecha_h:reg_fecha;tipo:word; var contador:word);
        var
          i: cardinal;
          leido: t_reg_polizas;
          aux_fvd_reg,aux_fvd1,aux_fvd2,tipo_cob:string;

        begin
          contador:=0;
          i := 0;
          case tipo of
            1:tipo_cob:='TR';
            2:tipo_cob:='RC';
            3:tipo_cob:='IRT';
            4:tipo_cob:='IRTP';
            5:tipo_cob:='TC';
          end;
          while (i < filesize(ap)) do
          begin
            leer_dato_pol(ap, i, leido);
            aux_fvd_reg:=inttostr(leido.vigencia_desde.ano)+inttostr(leido.vigencia_desde.mes)+inttostr(leido.vigencia_desde.dia);     //cargamos la fecha del dato leido
            aux_fvd1:=inttostr(reg_fecha_d.ano)+inttostr(reg_fecha_d.mes)+inttostr(reg_fecha_d.dia);                                   //cargamos las fronteras
            aux_fvd2:=inttostr(reg_fecha_h.ano)+inttostr(reg_fecha_h.ano)+inttostr(reg_fecha_h.ano);
            if (aux_fvd_reg>= aux_fvd1) and (leido.cobertura=tipo_cob) then
              if aux_fvd_reg<= aux_fvd2 then
                begin
                     contador:=contador+1;
                end;
              i := i + 1;
          end;
        end;
procedure encabezado1(FVD,FVDH:reg_fecha);
begin
    clrscr;
    gotoxy(46,2);
    writeln('------- ESTADISTICAS  -------');
    gotoxy(52,4);
    writeln('POLIZAS VENDIDAS');
    writeln('              DESDE: ',fvd.dia,'/',fvd.mes,'/',fvd.ano,'                                                       HASTA:',FVDH.dia,'/',FVDH.mes,'/',FVDH.ano);
    write('------------------------------------------------------------------------------------------------------------------------')
end;

procedure mostrar_polizas_distribucion_FVD(var ap:t_archivo_polizas;FVD,FVDH:reg_fecha);
          var
            i,cant_polizas:word;
            tipo:string;
          begin
           encabezado1(fvd,fvdh);
           for i:=1 to 5 do
             begin
               case i of
                1:tipo:='TODO RIESGO';
                2:tipo:='RESPONSABILIDAD CIVIL';
                3:tipo:='INCENDIO Y ROBO TOTAL';
                4:tipo:='INCENDIO Y ROBO TOTAL Y PARCIAL';
                5:tipo:='TERCERO COMPLETO';
               end;
             busqueda_polizas_entre_fechas(ap,fvd,fvdh,i,cant_polizas);
             gotoxy(38,8+i);
             write('Polizas vendidas ', tipo,': ',cant_polizas);
             end;
           readkey;

          end;

 procedure DISTRUBUCION_FVD(var ap:t_archivo_polizas);
    var
      reg_fecha_d,reg_fecha_h:reg_fecha;
      tipo_cob:shortstring;
       begin
         clrscr;
         gotoxy(28,8);
         writeln('Ingrese la fecha de inicio del período que desea consultar: ');
         ingresar_validar_fecha_completo_2(reg_fecha_d,1,1);
         ingresar_validar_fecha_completo_2(reg_fecha_d,2,1);
         ingresar_validar_fecha_completo_2(reg_fecha_d,3,1);
         gotoxy(28,14);
         writeln('Ingrese la fecha de fin del período que desea consultar:');
          ingresar_validar_fecha_completo_2(reg_fecha_h,1,11);
         ingresar_validar_fecha_completo_2(reg_fecha_h,2,11);
         ingresar_validar_fecha_completo_2(reg_fecha_h,3,11);
         mostrar_polizas_distribucion_FVD(ap,reg_fecha_d,reg_fecha_h);



       end;
 //AQUI SE ENCUENTRAN LOS PROCEDIMIENTOS Y FUNCIONES RELACIONADAS A ESTADISTICAS (2).

 procedure menu_estadistica(var Ap:t_archivo_polizas;var a:t_archivo_clientes);
           var
             res:string;
             begin
                   clrscr;
                   gotoxy(35,10);
                   writeln('0: VOLVER');
                   gotoxy(35,12);
                   writeln('1: DISTRIBUCION(FECHA DE VIGENCIA DESDE)');
                   gotoxy(35,14);
                   writeln('2:PORCENTAJE DE LA CARTERA DE POLIZAS VIGENTES');
                   gotoxy(35,16);
                   writeln('3:DISTRIBUCION DE LA CARTERA POR EDAD DE CONTRATANTE ');
                   gotoxy(35,18);
                   writeln('4: ELECCION');
                   res:=readkey;
                   case res of
                     '1':DISTRUBUCION_FVD(AP);
                     //'2':PORCENTAJE_DE_CARTERA(AP);
                     //'3':DISTRIBUCION_CARTERA_EDAD(AP,A);
                   else
                      mensaje_opcion_invalida;
               end;
             end;

begin

end.
