% --- Problemas 4 y 5: Oscilaciones ---
d = 1e-10; % 1 Angstrom [cite: 28, 52]
q_fija = 100 * 1.602e-19; % 100 veces carga protón [cite: 28]
m_e = 9.109e-31;
pos_fijas = [0, d/2; 0, -d/2]; % Figura 2 [cite: 27, 49]

dt = 1e-18; % Paso de tiempo muy pequeño para escala atómica
pos = [0.1e-10, 0]; % Desplazamiento inicial en x [cite: 51]
vel = [0, 0];
hist_x = [];

for i = 1:200
    % Fuerza neta de las dos cargas fijas
    Ex = 0;
    for j = 1:2
        r_vec = [pos(1) - pos_fijas(j,1), pos(2) - pos_fijas(j,2)];
        r_mag = norm(r_vec);
        Ex = Ex + k * q_fija * r_vec(1) / r_mag^3;
    end
    accel = (-e * Ex) / m_e; % F = ma
    vel(1) = vel(1) + accel * dt;
    pos(1) = pos(1) + vel(1) * dt;
    hist_x(i) = pos(1);
end

figure(4);
plot(hist_x); title('Oscilación del electrón (Posición x)');
xlabel('Pasos de tiempo'); ylabel('x (m)');