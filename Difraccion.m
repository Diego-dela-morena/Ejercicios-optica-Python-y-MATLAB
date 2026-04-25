clc; close all; clear all
disp("SIMULADOR DE DIFRACCIÓN")
disp("Presione una tecla para continuar.")
pause


%% PARÁMETROS DE LA FUENTE

theta = linspace(deg2rad(-1), deg2rad(1), 2001);

a = nan;
while isnan(a)
    a = input('Ingrese el valor de la apertura de la rendija en mm: ',"s");
    a = str2double(a);
    if isnan(a)
        disp("El valor introducido de la apertura no es válido.")
    end
end

lambda = nan;
while isnan(lambda)
    lambda = input('Ingrese el valor de la longitud de onda en nm: ', "s");
    lambda = str2double(lambda);
    if isnan(lambda)
        disp("El valor introducido de la longitud de onda no es válido.")
    end
end

A = nan;
while isnan(A)
    A = input('Ingrese el valor de la amplitud (A): ','s');
    A = str2double(A);
    if isnan(A)
        disp("El valor de A no es válido");
    end
end

I0 = 1/2 * 3 * 10^8 * 8.85 * 10^(-12) * A^2;

%% CÁLCULO DE LA INTENSIDAD DE DIFRACCIÓN

beta = a .* 10^6 .* sin(theta) / lambda;
I = I0 .* (sinc(beta)).^2;


%% VISUALIZACIÓN

plot(rad2deg(theta),I,"LineWidth",1.5,"Color","b"); 
title("Patrón de difracción")
xlabel("Ángulo de difracción (º)")
ylabel("Intensidad de difracción")
xlim([-0.5,0.5]);
disp("Pulse una tecla para abrir visualización del patrón en la pantalla.")
pause


%% VISUALIZACIÓN DEL PATRÓN EN LA PANTALLA

figure;
pattern_2d = repmat(I,100,1);
% imagesc(rad2deg(theta), [0 1], pattern_2d);
imagesc(rad2deg(theta), [0 1], log(pattern_2d+1e-5));
colormap(gray);
colorbar;
title('Patrón de Difracción en la Pantalla');
xlabel('Desviación del rayo difractado (º)');
set(gca, 'YTick', []);
xlim([-0.5,0.5]);