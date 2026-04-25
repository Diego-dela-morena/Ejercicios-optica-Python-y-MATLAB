close all; clc; clear all
disp("SIMULADOR DOBLE RENDIJA DE YOUNG")
disp("Pulse una tecla para continuar.")
pause

%% ESTABLECER PARÁMETROS DE LA ONDA

lambda = nan;
while isnan(lambda)
    lambda = input('Ingrese el valor de la longitud de onda en nm (lambda): ','s');
    lambda = str2double(lambda);
    if isnan(lambda)
        disp("El valor de lambda no es válido")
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

k = 2 * pi ./ (lambda * 10^-9);
I0 = 1/2 * 3 * 10^8 * 8.85 * 10^(-12) * A^2;


%% ESTABLECER PARÁMETROS DE LA DOBLE RENDIJA

a = nan;
while isnan(a)
    a = input('Ingrese el valor de la separación entre rendijas en mm: ','s');
    a = str2double(a);
    if isnan(a)
        disp("El valor de a no es válido");
    end
end

d = nan;
while isnan(d)
    d = input('Ingrese el valor de la distancia desde la fuente de luz hasta la doble rendija en cm: ','s');
    d = str2double(d);
    if isnan(d)
        disp("El valor de d no es válido");
    end
end

D = nan;
while isnan(D)
    D = input('Ingrese el valor de la distancia desde la doble rendija hasta la pantalla en metros: ','s');
    D = str2double(D);
    if isnan(D)
        disp("El valor de d no es válido");
    end
end

h = nan;
while isnan(h)
    h = input('Ingrese el valor de la altura a la que se encuentra la fuente en cm según convenio (0 en eje central): ','s');
    h = str2double(h);
    if isnan(h)
        disp("El valor de h no es válido");
    end
end


%% CÁLCULO DEL DESFASE Y ONDA RESULTANTE

b1 = sqrt((h/100 - a/2000)^2 + (d/100)^2);
b2 = sqrt((h/100 + a/2000)^2 + (d/100)^2);

y_mm = (a/2 + 20:-0.05:-a/2 - 20);
y = y_mm/1000;

r1 = sqrt(D^2 + (y - a/2000).^2);
r2 = sqrt(D^2 + (y + a/2000).^2);

desfase = k .* ((r1 - r2) + (b1 - b2));
If = 2 .* I0 + 2 .* I0 .* cos(desfase);


%% GRÁFICA RESULTANTE

plot(y_mm,If,"LineWidth", 1.5, "Color", "b")
title('Patrón de Interferencia de la Doble Rendija');
xlabel('Posición en la pantalla (mm)');
ylabel('Intensidad (W/m^2)');
xlim([-20-a, 20+a]);
pause
disp("Pulse una tecla para abrir visualización del patrón en la pantalla.")


%% VISUALIZACIÓN DEL PATRÓN EN LA PANTALLA

figure; 
pattern_2d = repmat(If, 100, 1); 

imagesc(y_mm, [0 1], pattern_2d); 

% Configuraciones estéticas
colormap(gray);
colorbar;
title('Patrón de Difracción en la Pantalla');
xlabel('Posición en la pantalla (mm)');
set(gca, 'YTick', []);