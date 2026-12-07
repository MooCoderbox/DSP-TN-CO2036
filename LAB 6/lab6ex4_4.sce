clear; clc; clf();

// 1. Khai bao mot chu ky co ban N = 6 (n tu -3 den 2)
N = 6;
n_period = -3:2;
x_period = [0, 1, 2, 3, 2, 1];

// Tao tin hieu tuan hoan x(n) tren 3 chu ky (n tu -9 den 8)
n = -9:8;
x = repmat(x_period, 1, 3);

// 2. Tinh cac he so DTFS c_k cho k tu -6 den 11 (2 chu ky pho)
k = -6:11;
c_k = zeros(1, length(k));
for idx = 1:length(k)
    c_k(idx) = (1/N) * sum(x_period .* exp(-%i * (2*%pi/N) * k(idx) * n_period));
end

// Loai bo sai so lam tron so thuc nho (~1e-16)
c_k = clean(c_k, 1e-12);
mag_ck = abs(c_k);
phase_ck = atan(imag(c_k), real(c_k));

// 3. Kiem chung he thuc Parseval in ra Console
P_time = (1/N) * sum(abs(x_period).^2);
c_one_period = c_k(k >= 0 & k < N);
P_freq = sum(abs(c_one_period).^2);

mprintf("Cong suat mien thoi gian P_time = %.6f (19/6 = %.6f)\n", P_time, 19/6);
mprintf("Cong suat mien tan so   P_freq = %.6f\n", P_freq);

// 4. Ve do thi
f = gcf();
f.figure_size = [1000, 750];

// Subplot 1: Tin hieu tuan hoan x(n)
subplot(3, 1, 1);
plot2d3(n, x);
plot(n, x, 'ro', 'MarkerSize', 5);
title("Tin hieu tuan hoan x(n) (chu ky N = 6)");
xlabel("n");
ylabel("x(n)");
ax1 = gca();
ax1.data_bounds = [-9.5, -0.2; 8.5, 3.5];
xgrid();

// Subplot 2: Pho bien do |c_k|
subplot(3, 1, 2);
plot2d3(k, mag_ck);
plot(k, mag_ck, 'bs', 'MarkerSize', 5);
title("Pho bien do |c_k|");
xlabel("Chi so hai k");
ylabel("|c_k|");
ax2 = gca();
ax2.data_bounds = [-6.5, -0.1; 11.5, 1.8];
xgrid();

// Subplot 3: Pho pha /_ c_k
subplot(3, 1, 3);
plot2d3(k, phase_ck);
plot(k, phase_ck, 'gd', 'MarkerSize', 5);
title("Pho pha /_ c_k (rad)");
xlabel("Chi so hai k");
ylabel("Pha (rad)");
ax3 = gca();
ax3.data_bounds = [-6.5, -%pi; 11.5, %pi];
xgrid();
