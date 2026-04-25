close all; clc; clear all;
disp("TRAZADO DE RAYOS MATRICIAL PARA LENTES GRUESAS")
disp("Pulse una tecla para continuar.")
pause

%% ESTABLECEMOS PARÁMETROS
n_aire=1;

% El usuario escribe el resto de parámetros de la lente
disp("Escoja parámetros de la lente:")

n_lente=nan;
% Bucle while evita que el usuario introduzca un ìndice menor a 1 o un
% valor no válido como una letra
while isnan(n_lente) || n_lente<1
    n_lente=input("Índice de refracción de la lente (por defecto 1.50): ", "s");
    n_lente=str2double(n_lente);
    if isnan(n_lente) || n_lente<1
        disp("El índice de refracción que escribiste no es válido.")
    end
end

R1=nan;
while isnan(R1)
    R1=input("Radio de curvatura de la lente en mm (signo según convenio): ", "s");
    R1=str2double(R1);
    if isnan(R1)
        disp("El radio de curvatura que escribiste no es válido.");
    end
end

R2=nan;
while isnan(R2)
    R2=input("Radio de curvatura de la lente en mm (signo según convenio): ", "s");
    R2=str2double(R2);
    if isnan(R2)
        disp("El radio de curvatura que escribiste no es válido.");
    end
end

d=nan;
while isnan(d) || d<=0
    d=input("Espesor de la lente en mm: ", "s");
    d=str2double(d);
    if isnan(d) || d<=0
        disp("El espesor que escribiste no es válido.");
    end
end

%% CREACIÓN DE LAS MATRICES
% Primera refracción aire-lente
R1_matriz=[1, 0; -((n_lente - n_aire) / (n_lente * R1)), (n_aire / n_lente)];
% Interfase dentro de la lente
T=[1, d; 0, 1];
% Segunda refracción lente-aire
R2_matriz=[1, 0; -((n_aire-n_lente)/(n_aire*R2)), n_lente/n_aire];

%% MATRIZ DEL SISTEMA COMPLETO
%Multiplicamos las matrices
M_sistema=R2_matriz*T*R1_matriz;

%% DEFINICIÓN DEL RAYO DE ENTRADA
y1=nan;
while isnan(y1)
    y1=input("Ingrese la altura del rayo de entrada en mm (signo según convenio): ", "s");
    y1=str2double(y1);
    if isnan(y1)
        disp("La altura del rayo de entrada que escribiste no es válida.");
    end
end

theta1=nan;
while isnan(theta1)
    theta1 = input("Ingrese el ángulo de incidencia del rayo en grados: ", "s");
    theta1 = str2double(theta1);
    if isnan(theta1)
        disp("El ángulo de incidencia que escribiste no es válido.");
    end
end
theta1=deg2rad(theta1);

rayo_in=[y1; theta1];

%% CÁLCULO DEL RAYO DE SALIDA
rayo_out=M_sistema*rayo_in;
% Extraemos los valores del rayo
y2=rayo_out(1);
theta2=rayo_out(2);
theta2=rad2deg(theta2);
clc
disp("RESULTADOS:")
disp("El rayo de salida saldrá a " + y2 + " mm del eje óptico");
disp("Con una inclinación de " + theta2 + "º");