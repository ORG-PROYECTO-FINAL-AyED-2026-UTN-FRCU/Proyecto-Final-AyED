unit u_estadisticas;
{$codepage UTF8}
interface
uses
    crt,ARCHIVO_POLIZAS,ARCHIVO_CLIENTES,u_clientes,u_polizas,SysUtils,listados,validaciones;
//encabezados formales de procedimientos
procedure menu_estadistica(var Ap:t_archivo_polizas;var a:t_archivo_clientes);


implementation


//AQUI SE ENCUENTRAN LOS PROCEDIMIENTOS Y FUNCIONES RELACIONADAS A ESTADISTICAS (1).
procedure busqueda_polizas_entre_fechas(var ap:t_archivo_polizas;reg_fecha_d,reg_fecha_h:reg_fecha1;tipo:word; var contador:word);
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
procedure encabezado1(FVD,FVDH:reg_fecha1);
begin
    clrscr;
    gotoxy(46,2);
    writeln('------- ESTADISTICAS  -------');
    gotoxy(52,4);
    writeln('POLIZAS VENDIDAS');
    writeln('              DESDE: ',fvd.dia,'/',fvd.mes,'/',fvd.ano,'                                                       HASTA:',FVDH.dia,'/',FVDH.mes,'/',FVDH.ano);
    write('------------------------------------------------------------------------------------------------------------------------')
end;

procedure mostrar_polizas_distribucion_FVD(var ap:t_archivo_polizas;FVD,FVDH:reg_fecha1);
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
    textbackground(blue);
    gotoxy(42,16);
    write('Pulse una tecla para continuar');
    normvideo;
    readkey();
end;
procedure DISTRUBUCION_FVD(var ap:t_archivo_polizas);
    var
      reg_fecha_d,reg_fecha_h:reg_fecha1;
      tipo_cob:shortstring;
      ano_vehiculo:word;
       begin
         ano_vehiculo:=2020;
         clrscr;
         gotoxy(28,8);
         writeln('Ingrese la fecha de inicio del período que desea consultar: ');
         ingresar_validar_fecha_completo_pol(reg_fecha_d,1,1,ano_vehiculo);
         ingresar_validar_fecha_completo_pol(reg_fecha_d,2,1,ano_vehiculo);
         ingresar_validar_fecha_completo_pol(reg_fecha_d,3,1,ano_vehiculo);
         repeat
           gotoxy(28,14);
           writeln('Ingrese la fecha de fin del período que desea consultar:');
           ingresar_validar_fecha_completo_pol(reg_fecha_h,1,11,ano_vehiculo);
           ingresar_validar_fecha_completo_pol(reg_fecha_h,2,11,ano_vehiculo);
           ingresar_validar_fecha_completo_pol(reg_fecha_h,3,11,ano_vehiculo);
           if not esfechamayor(reg_fecha_h,reg_fecha_d) then
             begin
               textbackground(red);
               gotoxy(18,20);
               writeln('LA FECHA DEL INFERIOR DEL INTERVALO NO PUEDE SER POSTERIOR QUE LA FECHA SUPERIOR DEL INTERVALO');
               normvideo;
               readkey();
               gotoxy(18,20);
               write('                                                                                                     ');
               gotoxy(28,16);
               write('                                                                                                     ');
               gotoxy(28,17);
               write('                                                                                                     ');
               gotoxy(28,18);
               write('                                                                                                     ');
             end;
         until esfechamayor(reg_fecha_h,reg_fecha_d);
         mostrar_polizas_distribucion_FVD(ap,reg_fecha_d,reg_fecha_h);
end;
 //AQUI SE ENCUENTRAN LOS PROCEDIMIENTOS Y FUNCIONES RELACIONADAS A ESTADISTICAS (2).
 function calculo_porcentaje(var ap:t_archivo_polizas;ano:cardinal):real;
          var
            cant_polizas_vigentes_ano,cant_polizas_vigentes:word;
            i:integer;
            reg_pol:t_reg_polizas;
          begin
           cant_polizas_vigentes:=0;
           cant_polizas_vigentes_ano:=0;
            for i:=0 to filesize(ap)-1 do
              begin
                   leer_dato_pol(ap,i,reg_pol);
                   if (reg_pol.estado) then
                     begin
                       cant_polizas_vigentes:=cant_polizas_vigentes+1;
                       if (reg_pol.ano_vehiculo=ano) then
                       cant_polizas_vigentes_ano:=cant_polizas_vigentes_ano+1;
                     end;
              end;
            if filesize(ap)<>0 then
            calculo_porcentaje:=cant_polizas_vigentes_ano*100/cant_polizas_vigentes;
          end;
 procedure porcentaje_de_cartera(var ap:t_archivo_polizas);
  var
   ano:cardinal;
   porcentaje:real;
 begin
  writeln('Ingrese el año del vehiculo');
  ingresar_ano(ano);
  porcentaje:=calculo_porcentaje(ap,ano);
  clrscr;
  gotoxy(7,15);

  write('La cantidad de polizas vigentes de vehiculos fabricados en ',ano,' sobre el total de polizas vigentes es: ');
  textcolor(green);
  writeln(porcentaje:0:2,'%');
  normvideo;
  textbackground(Blue);
    gotoxy(35,20);
    writeln('PRESIONE UNA TECLA PARA MOSTRAR NUEVAMENTE EL MENU');
    readkey;
    normvideo;
 end;
 //AQUI SE ENCUENTRAN LOS PROCEDIMIENTOS Y FUNCIONES RELACIONADAS A ESTADISTICAS (3).
procedure buscar_edades(var a:t_archivo_clientes;var menores_30,_30_a_menor_40,_40_a_menor_50,_50_a_menor_60,_60_a_mas,total_vigentes:word);
          var
           i,aux_edad:integer;
           reg_clientes:t_reg_clientes;
          begin
              menores_30:=0;
              _30_a_menor_40:=0;
              _40_a_menor_50:=0;
              _50_a_menor_60:=0;
              _60_a_mas:=0;
              total_vigentes:=0;
              for i:=1 to filesize(a)-1 do
                begin
                  leer_dato(a,i,reg_clientes);
                  aux_edad:=2026-reg_clientes.fecha_nacimiento.ano;
                  if (reg_clientes.estado) then
                  begin
                     inc(total_vigentes);
                    if (aux_edad<30) then
                       Inc(menores_30)
                       else
                         if (aux_edad<50) then
                           inc(_40_a_menor_50)
                           else
                             if (aux_edad<60) then
                               inc(_50_a_menor_60)
                               else
                                 if (aux_edad>=60) then
                                   inc(_60_a_mas);
                  end;

                end;
          end;
function porcentaje(var x,y:word):real;
         begin
           if y<>0 then
           porcentaje:=x*100/y
           else
             porcentaje:=0;
         end;
procedure listado_estadistica_edad(var menores_30,_30_a_menor_40,_40_a_menor_50,_50_a_menor_60,_60_a_mas,total_vigentes:word);
          begin
            clrscr;
            gotoxy(40,4);
            writeln('DISTRIBUCION DE CLIENTES ACTIVOS POR EDAD');
            gotoxy(32,6);
            write('Clientes menores de 30 años              :', menores_30,'            ');
            textcolor(green);
            writeln(porcentaje(menores_30,total_vigentes):0:2,'%');
            textcolor(lightgray);
            gotoxy(32,8);
            write('Clientes de 30 años a menores de 40 años :', _30_a_menor_40,'             ');
            textcolor(green);
            writeln('%',porcentaje(_30_a_menor_40,total_vigentes):0:2);
            textcolor(lightgray);
            gotoxy(32,10);
            write('Clientes de 40 años a menores de 50 años :', _40_a_menor_50,'             ');
            textcolor(green);
            writeln('%',porcentaje(_40_a_menor_50,total_vigentes):0:2);
            textcolor(lightgray);
            gotoxy(32,12);
            write('Clientes de 50 años a menores de 60 años :', _50_a_menor_60,'             ');
            textcolor(green);
            writeln('%',porcentaje(_50_a_menor_60,total_vigentes):0:2);
            textcolor(lightgray);
            gotoxy(32,14);
            write('Clientes de 60 años o mas                :', _60_a_mas,'             ');
            textcolor(green);
            writeln('%',porcentaje(_60_a_mas,total_vigentes):0:2);
            textcolor(lightgray);
          end;

procedure DISTRIBUCION_CARTERA_EDAD(var a:t_archivo_clientes);
var
  i,ctt:integer;
  menores_30,_30_a_menor_40,_40_a_menor_50,_50_a_menor_60,_60_a_mas,total_vigentes:word;
begin
  buscar_edades(a,menores_30,_30_a_menor_40,_40_a_menor_50,_50_a_menor_60,_60_a_mas,total_vigentes);
  listado_estadistica_edad(menores_30,_30_a_menor_40,_40_a_menor_50,_50_a_menor_60,_60_a_mas,total_vigentes);
  textbackground(blue);
  gotoxy(46,18);
  write('Pulse una tecla para continuar');
  normvideo;
  readkey();
end;
//AQUI SE ENCUENTRAN LOS PROCEDIMIENTOS Y FUNCIONES RELACIONADAS A ESTADISTICAS (4).
Procedure MOSTRAR_CANTIDAD_POLIZAS_ACTIVAS(Cont_C,Cont_FORD,Cont_F,Cont_VW,Cont_R,Total:word);
begin
   clrscr;
   gotoxy(40,4);
   writeln('DISTRIBUCION DE POLIZAS ACTIVAS POR MARCA');

   gotoxy(40,6);
   write('CHEVROLET:   ',Cont_C,'       ');
   textcolor(green);
   writeln(porcentaje(Cont_C,Total):0:2,'%');
   normvideo;

   gotoxy(40,8);
   write('FORD:        ',Cont_FORD,'       ');
   textcolor(green);
   writeln(porcentaje(Cont_FORD,Total):0:2,'%');
   normvideo;

   gotoxy(40,10);
   write('FIAT:        ',Cont_F,'       ');
   textcolor(green);
   writeln(porcentaje(Cont_F,Total):0:2,'%');
   normvideo;

   gotoxy(40,12);
   write('VOLKSWAGEN:  ',Cont_VW,'       ');
   textcolor(green);
   writeln(porcentaje(Cont_VW,Total):0:2,'%');
   normvideo;

   gotoxy(40,14);
   write('RENAULT:     ',Cont_R,'       ');
   textcolor(green);
   writeln(porcentaje(Cont_R,Total):0:2,'%');
   normvideo;

   gotoxy(40,16);
   writeln('TOTAL DE POLIZAS ACTIVAS: ',Total);

   textbackground(blue);
   gotoxy(44,20);
   write('Pulse una tecla para continuar');
   normvideo;
   readkey();
end;



Procedure CANTIDAD_POLIZAS_ACTIVAS(var AP:t_archivo_polizas);
var
   Cont_C,Cont_FORD,Cont_F,Cont_VW,Cont_R,Total:word;
   Reg:t_reg_polizas;
   I:Integer;
begin
   Cont_C:=0;
   Cont_FORD:=0;
   Cont_F:=0;
   Cont_VW:=0;
   Cont_R:=0;
   Total:=0;
   for I:=0 to filesize(AP)-1 do
   begin
      leer_dato_pol(AP,I,Reg);
      if Reg.estado=true then
      begin
         case Reg.marca of
            'Chevrolet':Inc(Cont_C);
            'Ford':Inc(Cont_FORD);
            'Fiat':Inc(Cont_F);
            'Volkswagen':Inc(Cont_VW);
            'Renault':Inc(Cont_R);
         end;
         Inc(Total);
      end;
   end;
   MOSTRAR_CANTIDAD_POLIZAS_ACTIVAS(Cont_C,Cont_FORD,Cont_F,Cont_VW,Cont_R,Total);
end;




procedure menu_estadistica(var Ap:t_archivo_polizas;var a:t_archivo_clientes);
var
  res:string;
  vc:Boolean;
begin
  repeat
      vc:=False;
      clrscr;
      gotoxy(35,10);
      writeln('0: VOLVER');
      gotoxy(35,12);
      writeln('1: DISTRIBUCION(FECHA DE VIGENCIA DESDE)');
      gotoxy(35,14);
      writeln('2: PORCENTAJE DE LA CARTERA DE POLIZAS VIGENTES');
      gotoxy(35,16);
      writeln('3: DISTRIBUCION DE LA CARTERA POR EDAD DE CONTRATANTE ');
      gotoxy(35,18);
      writeln('4: DISTRIBUCION DE POLIZAS ACTIVAS POR MARCA');
      res:=readkey;
      case res of
      '0':vc:=True;
      '1':begin
            DISTRUBUCION_FVD(AP);
            vc:=True;
          end;
      '2':begin
            PORCENTAJE_DE_CARTERA(AP);
            vc:=True;
          end;
      '3':begin
           DISTRIBUCION_CARTERA_EDAD(A);
           vc:=True;
          end;
      '4':begin
            vc:=True;
            CANTIDAD_POLIZAS_ACTIVAS(AP)
          end
      else
        mensaje_opcion_invalida;
      end;
  until vc=true;
end;

begin

end.
