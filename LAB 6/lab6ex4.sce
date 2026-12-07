clear; clc; clf();

// 1. Khai bao truc tan so chuan hoa w trong [-pi, pi]
w = linspace(-%pi, %pi, 1000);

// 2. Tinh dap ung tan so H(e^{jw}) theo cong thuc giai tich
H_analytic = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));

// 3. Kiem chung bang dap ung xung h(n) qua ham filter()
N = 50; // Do dai cua so quan sat h(n) (du lon vi |p| = sqrt(0.2) ~ 0.447)
n = 0:N-1;
delta = [1, zeros(1, N-1)];
b = [1];             // He so cua x(n)
a = [1, 0.1, 0.2];   // He so cua y(n), y(n-1), y(n-2)
h = filter(b, a, delta);

// Tinh DTFT tu chuoi h(n)
H_numeric = zeros(w);
for k = 1:N
    H_numeric = H_numeric + h(k) * exp(-%i * w * n(k));
end

// Tinh pho bien do va pho pha
mag_analytic = abs(H_analytic);
phase_analytic = atan(imag(H_analytic), real(H_analytic));

mag_numeric = abs(H_numeric);
phase_numeric = atan(imag(H_numeric), real(H_numeric));

// 4. Ve do thi
f = gcf();
f.figure_size = [1000, 750];

// Subplot 1: Dap ung xung h(n)
subplot(3, 1, 1);
plot2d3(n(1:25), h(1:25));
plot(n(1:25), h(1:25), 'ro', 'MarkerSize', 4);
title("Dap ung xung h(n) cua he thong LTI");
xlabel("n");
ylabel("h(n)");
xgrid();

// Subplot 2: Pho bien do |H(e^{jw})|
subplot(3, 1, 2);
plot(w, mag_analytic, 'b-', 'LineWidth', 2);
plot(w(1:25:$), mag_numeric(1:25:$), 'ro', 'MarkerSize', 4);
title("Pho bien do |H(e^{jw})|");
xlabel("w (rad/mau)");
ylabel("|H(e^{jw})|");
legend(["Giai tich H(e^{jw})"; "DTFT tu h(n)"], 1);
ax1 = gca();
ax1.data_bounds = [-%pi, 0; %pi, max(mag_analytic)*1.15];
xgrid();

// Subplot 3: Pho pha /_ H(e^{jw})
subplot(3, 1, 3);
plot(w, phase_analytic, 'g-', 'LineWidth', 2);
plot(w(1:25:$), phase_numeric(1:25:$), 'ro', 'MarkerSize', 4);
title("Pho pha /_ H(e^{jw}) (rad)");
xlabel("w (rad/mau)");
ylabel("Pha (rad)");
legend(["Giai tich H(e^{jw})"; "DTFT tu h(n)"], 1);
ax2 = gca();
ax2.data_bounds = [-%pi, -%pi/2; %pi, %pi/2];
xgrid();
