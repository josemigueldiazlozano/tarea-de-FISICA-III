% --- Problema 2: Campo de Cargas Puntuales ---
function [E_total, mag, angs] = calcular_campo()
    k = 8.987e9; % Constante de Coulomb [cite: 11]
    
    % (b) Datos del problema [cite: 13, 14]
    cargas = [1e-9, 1e-9]; % Se asumen cargas q1 y q2 de 1nC
    posiciones = [5, 1, 0; -3, 4, 0]; % Coordenadas x, y, z 
    punto_P = [2, 6, 0]; % Punto de interés [cite: 14]
    
    E_total = [0, 0, 0];
    for i = 1:length(cargas)
        r_vec = punto_P - posiciones(i,:); % Vector distancia [cite: 10]
        r_mag = norm(r_vec);
        % Componentes Eix, Eiy [cite: 11]
        E_total = E_total + (k * cargas(i) / r_mag^3) * r_vec;
    end
    
    mag = norm(E_total); % Magnitud del campo [cite: 12]
    % Ángulos directores para 3D (x, y, z) [cite: 17]
    angs = acosd(E_total / mag); 
    
    fprintf('Magnitud: %.4f N/C\n', mag);
    fprintf('Ángulos con ejes (X, Y, Z): %.2f°, %.2f°, %.2f°\n', angs);
end