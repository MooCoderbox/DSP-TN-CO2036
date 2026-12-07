clear; clc; clf();

// Tham so tin hieu (A > 0, a > 0)
A = 1;
a = 2;

// Truc thoi gian t va truc tan so F (Hz)
t = linspace(-3, 3, 1000);
F = linspace(-3, 3, 1000);

// --- CAU (a): xa(t) = A * exp(-a*t) * u(t) ---
xa_1 = (A * exp(-a * t)) .* bool2s(t >= 0);
Xa_1 = A ./ (a + %i * 2 * %pi * F);
mag_1 = abs(Xa_1);
phase_1 = atan(imag(Xa_1), real(Xa_1));

// --- CAU (b): xa(t) = A * exp(-a*|t|) ---
xa_2 = A * exp(-a * abs(t));
Xa_2 = (2 * A * a) ./ (a^2 + (2 * %pi * F).^2);
mag_2 = abs(Xa_2);
phase_2 = atan(imag(Xa_2), real(Xa_2));

// Thiet lap cua so do thi
f = gcf();
f.figure_size = [1200, 650];

// === HANG 1: CAU (a) ===
subplot(2, 3, 1);
plot(t, xa_1, 'k-', 'LineWidth', 1.8);
title("(a) Tin hieu x_a(t) = A e^{-at} u(t)");
xlabel("t (s)"); ylabel("Bien do");
ax = gca(); ax.data_bounds = [-3, -0.1; 3, A*1.2];
xgrid();

subplot(2, 3, 2);
plot(F, mag_1, 'b-', 'LineWidth', 1.8);
title("(a) Pho bien do |X_a(F)|");
xlabel("F (Hz)"); ylabel("|X_a(F)|");
ax = gca(); ax.data_bounds = [-3, 0; 3, max(mag_1)*1.2];
xgrid();

subplot(2, 3, 3);
plot(F, phase_1, 'r-', 'LineWidth', 1.8);
title("(a) Pho pha /_ X_a(F)");
xlabel("F (Hz)"); ylabel("Pha (rad)");
ax = gca(); ax.data_bounds = [-3, -%pi/2; 3, %pi/2];
xgrid();

// === HANG 2: CAU (b) ===
subplot(2, 3, 4);
plot(t, xa_2, 'k-', 'LineWidth', 1.8);
title("(b) Tin hieu x_a(t) = A e^{-a|t|}");
xlabel("t (s)"); ylabel("Bien do");
ax = gca(); ax.data_bounds = [-3, -0.1; 3, A*1.2];
xgrid();

subplot(2, 3, 5);
plot(F, mag_2, 'b-', 'LineWidth', 1.8);
title("(b) Pho bien do |X_a(F)|");
xlabel("F (Hz)"); ylabel("|X_a(F)|");
ax = gca(); ax.data_bounds = [-3, 0; 3, max(mag_2)*1.2];
xgrid();

subplot(2, 3, 6);
plot(F, phase_2, 'r-', 'LineWidth', 1.8);
title("(b) Pho pha /_ X_a(F)");
xlabel("F (Hz)"); ylabel("Pha (rad)");
ax = gca(); ax.data_bounds = [-3, -%pi/2; 3, %pi/2];
xgrid();
