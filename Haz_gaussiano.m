close all; clc; clear all;
disp("--- SIMULADOR PERFIL LÁSER GAUSSIANO 2D ---")
disp("Presione una tecla para continuar.")
pause


%% PARÁMETROS DEL LÁSER
I0 = 1.0;

radio = nan;
while isnan(radio)
    radio = input('Ingrese el radio del haz del láser (en mm): ',"s");
    radio = str2double(radio);
    if isnan(radio)
        disp("El valor del radio introducido no es válido.")
    end
end


%% CREACIÓN DEL ESPACIO 2D (LA PANTALLA)

x_mm = linspace(-radio-5, radio+5, 500);
y_mm = linspace(-radio-5, radio+5, 500);
[X, Y] = meshgrid(x_mm, y_mm);


%% CÁLCULO DEL HAZ

r = sqrt(X.^2 + Y.^2);
I = I0 .* exp(-2 .* (r.^2)./(radio^2));


%% VISUALIZACIÓN

figure("Name", "Perfil del haz gaussiano");
imagesc(x_mm, y_mm, I);
colormap("hot");
colorbar;
axis image;
title("Perfil del haz gaussiano")
xlabel('Posición X (mm)');
ylabel('Posición Y (mm)');