% --- Problema 3: Trazado de Líneas de Campo ---
ds = 0.1; % Paso delta s 
pos_q = [-1, 0; 1, 0]; % Caso (b): Carga + en (-1,0) y - en (1,0) [cite: 24]
q = [1e-9, -1e-9];
k = 8.987e9;

figure(3); hold on;
for ang = 0:pi/4:2*pi % Iniciar líneas desde la carga positiva
    xc = -1 + 0.1*cos(ang); yc = 0.1*sin(ang);
    for p = 1:150
        Ex = 0; Ey = 0;
        for i = 1:2
            r = sqrt((xc-pos_q(i,1))^2 + (yc-pos_q(i,2))^2);
            Ex = Ex + k*q(i)*(xc-pos_q(i,1))/r^3; % [cite: 20]
            Ey = Ey + k*q(i)*(yc-pos_q(i,2))/r^3;
        end
        E = sqrt(Ex^2 + Ey^2);
        
        % Siguiente punto 
        xn = xc + (Ex/E)*ds;
        yn = yc + (Ey/E)*ds;
        
        line([xc xn], [yc yn], 'Color', 'r');
        xc = xn; yc = yn; % Repetir el proceso [cite: 23]
    end
end
title('Líneas de campo: Dipolo Eléctrico');
axis([-2 2 -2 2]); grid on;