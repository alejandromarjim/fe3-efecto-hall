% Efecto Hall: constante de Hall, portadores, movilidad y anchura de la banda prohibida
% Fisica Experimental III - UCLM
% Lee tres archivos CSV (una fila de cabecera):
%   hall_B.csv           B (mT), U_H (mV)          a corriente I fija
%   hall_I.csv           I (mA), U_H (mV)          a campo B fijo
%   conductividad_T.csv  T (C), U_muestra (V)      con B = 0, durante el calentamiento
% Si no estan, usa los datos de ejemplo (simulados, de una muestra de silicio).
clear; close all;

% ---- Datos de la muestra y de la medida (cambielos por los suyos)
d  = 0.5e-3;     % espesor de la muestra (m)
Lm = 20e-3;      % longitud entre contactos de tension (m)
w  = 10e-3;      % anchura de la muestra (m)
I_fija = 2e-3;   % corriente en la medida U_H frente a B (A)
B_fijo = 0.25;   % campo en la medida U_H frente a I (T)
I_T = 2e-3;      % corriente en la medida con temperatura (A)
T_intr = 330;    % temperatura (C) a partir de la cual la muestra es intrinseca
q  = 1.602176634e-19;   % C
kB = 1.380649e-23;      % J/K

%% 1. U_H frente a B: constante de Hall
f1 = 'hall_B.csv';
if ~isfile(f1)
    f1 = fullfile('..', 'datos', 'hall_B_ejemplo.csv');
end
fprintf('Datos: %s\n', f1);
D = readmatrix(f1);
x = D(:,1) * 1e-3;      % B (T)
y = D(:,2) * 1e-3;      % U_H (V)
% Ajuste lineal por minimos cuadrados con incertidumbres
% y = m*x + b
N = numel(x);
m = (N*sum(x.*y) - sum(x)*sum(y)) / (N*sum(x.^2) - sum(x)^2);
b = mean(y) - m*mean(x);
s = sqrt(sum((y - m*x - b).^2) / (N - 2));
Sxx = sum((x - mean(x)).^2);
dm = s / sqrt(Sxx);
db = s * sqrt(1/N + mean(x)^2/Sxx);
RH  = m * d / I_fija;            % U_H = R_H*I*B/d
dRH = dm * d / I_fija;
fprintf('R_H = (%.3e +/- %.1e) m^3/C\n', RH, dRH);
if RH < 0
    disp('R_H < 0: los portadores mayoritarios son electrones (tipo n)');
else
    disp('R_H > 0: los portadores mayoritarios son huecos (tipo p)');
end
n_port = 1 / (abs(RH) * q);
fprintf('Densidad de portadores: n = %.2e m^-3\n', n_port);
figure;
plot(D(:,1), D(:,2), 'o', D(:,1), (m*x + b)*1e3, '-');
xlabel('B (mT)'); ylabel('U_H (mV)'); grid on;
title('Tension Hall frente al campo');

%% 2. U_H frente a I (comprobacion)
f2 = 'hall_I.csv';
if ~isfile(f2)
    f2 = fullfile('..', 'datos', 'hall_I_ejemplo.csv');
end
fprintf('Datos: %s\n', f2);
D2 = readmatrix(f2);
x = D2(:,1) * 1e-3;     % I (A)
y = D2(:,2) * 1e-3;     % U_H (V)
% Ajuste lineal por minimos cuadrados con incertidumbres
% y = m*x + b
N = numel(x);
m = (N*sum(x.*y) - sum(x)*sum(y)) / (N*sum(x.^2) - sum(x)^2);
b = mean(y) - m*mean(x);
s = sqrt(sum((y - m*x - b).^2) / (N - 2));
Sxx = sum((x - mean(x)).^2);
dm = s / sqrt(Sxx);
db = s * sqrt(1/N + mean(x)^2/Sxx);
RH2 = m * d / B_fijo;
fprintf('Con U_H frente a I: R_H = (%.3e +/- %.1e) m^3/C\n', RH2, dm*d/B_fijo);
figure;
plot(D2(:,1), D2(:,2), 'o', D2(:,1), (m*x + b)*1e3, '-');
xlabel('I (mA)'); ylabel('U_H (mV)'); grid on;

%% 3. Conductividad y movilidad a temperatura ambiente
f3 = 'conductividad_T.csv';
if ~isfile(f3)
    f3 = fullfile('..', 'datos', 'conductividad_T_ejemplo.csv');
end
fprintf('Datos: %s\n', f3);
D3 = readmatrix(f3);
Tc = D3(:,1);            % C
Um = D3(:,2);            % V
sigma = I_T * Lm ./ (Um * w * d);    % S/m
sigma0 = sigma(1);                   % primera medida, a temperatura ambiente
mu = abs(RH) * sigma0;
fprintf('sigma_0 = %.2f S/m,  mu_H = %.4f m^2/(V s)\n', sigma0, mu);

%% 4. Anchura de la banda prohibida: ln(sigma) frente a 1/T
TK = Tc + 273.15;
x = 1 ./ TK;
y = log(sigma);
sel = Tc >= T_intr;               % solo la region intrinseca
xs = x; ys = y;
x = xs(sel); y = ys(sel);
% Ajuste lineal por minimos cuadrados con incertidumbres
% y = m*x + b
N = numel(x);
m = (N*sum(x.*y) - sum(x)*sum(y)) / (N*sum(x.^2) - sum(x)^2);
b = mean(y) - m*mean(x);
s = sqrt(sum((y - m*x - b).^2) / (N - 2));
Sxx = sum((x - mean(x)).^2);
dm = s / sqrt(Sxx);
db = s * sqrt(1/N + mean(x)^2/Sxx);
Eg  = -2 * kB * m / q;           % ln(sigma) = -Eg/(2 kB T) + cte
dEg = 2 * kB * dm / q;
fprintf('E_g = (%.3f +/- %.3f) eV\n', Eg, dEg);
figure;
plot(xs*1e3, ys, 'o', x*1e3, m*x + b, '-', 'LineWidth', 1.5);
xlabel('1/T (10^{-3} K^{-1})'); ylabel('ln(\sigma / (S/m))'); grid on;
legend('datos', 'ajuste (region intrinseca)');
