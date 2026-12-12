// ====================================================================
// Lab 7 - Exercise 5: Tin hieu sin 20 diem va pho DFT X(k)
// ====================================================================
clear;
clc;
clf;

N = 20;
n = 0:(N - 1);
k = 0:(N - 1);

// Tin hieu x(n) = sin(2*pi*2*n / N)
x = sin(2 * %pi * 2 * n / N);

// Tinh DFT bang fft()
X_fft = fft(x);

// Ket qua ly thuyet: X(2) = -10j, X(18) = 10j (chi so Scilab bat dau tu 1)
X_theory = zeros(1, N);
X_theory(2 + 1) = -10 * %i;
X_theory(18 + 1) = 10 * %i;

err = max(abs(X_fft - X_theory));

// In ket qua kiem chung ra Console
mprintf("X(2)  tu fft() = %.4f %+.4fj\n", real(X_fft(3)), imag(X_fft(3)));
mprintf("X(18) tu fft() = %.4f %+.4fj\n", real(X_fft(19)), imag(X_fft(19)));
mprintf("Sai so lon nhat giua fft() va ly thuyet: %e\n", err);

// --- Ve do thi 3 subplot  ---
figure(1);

// Subplot 1: Dang song x(n)
subplot(3, 1, 1);
plot2d3('gnn', n, x);
plot(n, x, 'bo');
xtitle('Dạng sóng tín hiệu x(n) = sin(4*pi*n / 20), 0 <= n <= 19', 'n', 'x(n)');
gca().data_bounds = [-0.8, -1.3; 19.8, 1.3];
xgrid();

// Subplot 2: Pho bien do |X(k)|
subplot(3, 1, 2);
plot2d3('gnn', k, abs(X_fft));
plot(k, abs(X_fft), 'ro');
xtitle('Phổ biên độ |X(k)|', 'k', '|X(k)|');
gca().data_bounds = [-0.8, -1; 19.8, 12];
xgrid();

// Subplot 3: Phan ao Im{X(k)}
subplot(3, 1, 3);
plot2d3('gnn', k, imag(X_fft));
plot(k, imag(X_fft), 'mo');
xtitle('Phần ảo Im{X(k)}', 'k', 'Im{X(k)}');
gca().data_bounds = [-0.8, -12; 19.8, 12];
xgrid();
