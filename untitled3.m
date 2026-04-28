% --- Problema 1: Electrón en Campo Uniforme ---
e = 1.602e-19;      % Carga elemental (C)
me = 9.109e-31;     % Masa del electrón (kg)
v0x = 3e6;          % Velocidad inicial horizontal (m/s) 
E_y = 400;          % Campo eléctrico hacia arriba (N/C) 
t = 0:100e-9:3000e-9; % Tiempo de 0 a 3000 ns 

% Aceleración (F = qE = ma) -> a = qE/m
% La carga del electrón es negativa, así que la fuerza es hacia abajo 
ay = (-e * E_y) / me; 

x = v0x * t;        % x = v0 * t
y = 0.5 * ay * t.^2; % y = 1/2 * a * t^2

% (a) Figura estática [cite: 5, 47]
figure(1);
plot(x*1e3, y*1e3, 'bo-', 'MarkerSize', 4);
title('Figura 1: Movimiento de un electrón en un campo eléctrico');
xlabel('x (mm)'); ylabel('y (mm)'); grid on;

% (b) Animación 
figure(2);
h = plot(NaN, NaN, 'ro', 'MarkerFaceColor', 'r');
axis([0 max(x*1e3) min(y*1e3) 1]);
title('Animación del Movimiento del Electrón');
xlabel('x (mm)'); ylabel('y (mm)'); grid on;

for i = 1:length(t)
    set(h, 'XData', x(i)*1e3, 'YData', y(i)*1e3);
    drawnow; % Actualiza la figura para la animación
    pause(0.05);
end