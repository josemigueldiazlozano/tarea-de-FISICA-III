% --- Problema 6: Simetría en Polígonos (El Reloj) ---
function problema_6()
    k = 8.987e9;
    Q_test = 1e-9; % Carga de prueba en el centro
    q = 1e-9;      % Cargas en los vértices
    R = 1;         % Radio del polígono

    % (a) 12 cargas iguales (Reloj)
    [F12, ~] = calcular_fuerza_poligono(12, q, Q_test, R, false);
    fprintf('6(a) Fuerza neta con 12 cargas: %.2e N (Equilibrio)\n', F12);

    % (b) Se quita la carga de las 6 en punto (índice correspondiente a 270°)
    [F11, dir11] = calcular_fuerza_poligono(12, q, Q_test, R, true);
    fprintf('6(b) Fuerza al quitar una carga: %.2e N, Dirección: %.2f°\n', F11, dir11);

    % (c) 13 cargas iguales
    [F13, ~] = calcular_fuerza_poligono(13, q, Q_test, R, false);
    fprintf('6(c) Fuerza neta con 13 cargas: %.2e N (Equilibrio)\n', F13);

    % (d) Se quita una de las 13
    [F12_13, dir12_13] = calcular_fuerza_poligono(13, q, Q_test, R, true);
    fprintf('6(d) Fuerza al quitar una de las 13: %.2e N\n', F12_13);
end

function [mag, ang] = calcular_fuerza_poligono(n, q, Q, R, quitar_una)
    k = 8.987e9;
    Fx = 0; Fy = 0;
    
    % Generar posiciones de las cargas en el polígono
    paso = 1;
    if quitar_una, paso = 2; end % Saltamos la primera carga si se requiere quitar una
    
    for i = paso:n
        theta = (i-1) * (2*pi/n);
        xi = R * cos(theta);
        yi = R * sin(theta);
        
        % Distancia al centro (0,0) es R
        F = (k * q * Q) / R^2;
        % La fuerza sobre Q apunta hacia afuera (si son del mismo signo)
        Fx = Fx - F * cos(theta); 
        Fy = Fy - F * sin(theta);
    end
    
    mag = sqrt(Fx^2 + Fy^2);
    ang = atan2d(Fy, Fx);
end