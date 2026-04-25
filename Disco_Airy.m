clc; close all; clear all;
disp("--- ÓPTICA DE FOURIER: DISCO DE AIRY ---")
disp("Presione una tecla para continuar.")
pause


%% CREACIÓN DE LA APERTURA (LA PUPILA)

theta = linspace(deg2rad(-1), deg2rad(1), 4001);
r = nan;
while isnan(r)
    r = input('Ingrese el valor del radio de la pupila en mm: ',"s");
    r = str2double(r);
    if isnan(r)
        disp("El valor introducido del radio de la rendija no es válido.")
    end
end
r = r / 1000;

lambda = nan;
while isnan(lambda)
    lambda = input('Ingrese el valor de la longitud de onda en nm: ', "s");
    lambda = str2double(lambda);
    if isnan(lambda)
        disp("El valor introducido de la longitud de onda no es válido.")
    end
end
lambda = lambda / 10^9;

A = nan;
while isnan(A)
    A = input('Ingrese el valor de la amplitud (A): ','s');
    A = str2double(A);
    if isnan(A)
        disp("El valor de A no es válido");
    end
end

I0 = 1/2 * 3 * 10^8 * 8.85 * 10^(-12) * A^2;
x = (2 * pi * r / lambda) .* sin(theta);
I = I0 .* (2 .* besselj(1, x) ./ x).^2;
I(x == 0) = I0;


%% VISUALIZACIÓN

plot(rad2deg(theta),I,"LineWidth",1.5,"Color","b"); 
title("Patrón de difracción")
xlabel("Ángulo de difracción (º)")
ylabel("Intensidad de difracción")
xlim([-0.15,0.15]);
disp("Pulse una tecla para abrir visualización del patrón en la pantalla.")
pause


%% VISUALIZACIÓN DEL PATRÓN EN LA PANTALLA

[ThetaX, ThetaY] = meshgrid(theta, theta);
ThetaR = sqrt(ThetaX.^2 + ThetaY.^2); 
x_2d = (2 * pi * r / lambda) .* sin(ThetaR);
I_2d = I0 .* (2 .* besselj(1, x_2d) ./ x_2d).^2;
I_2d(x_2d == 0) = I0;

imagesc(rad2deg(theta), rad2deg(theta), log(I_2d+1e-5));
colormap(gray);
axis image;
title('Patrón de Difracción (Disco de Airy)');
xlabel('Ángulo X (º)');
ylabel('Ángulo Y (º)');
xlim([-0.15, 0.15]);
ylim([-0.15, 0.15]);