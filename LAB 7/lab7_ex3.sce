// ====================================================================
// Lab 7 - Exercise 3: Kiem chung tinh chat dich tan so vong cua DFT
// ====================================================================
clear;
clc;
clf;

N = 5;
n = 0:(N - 1);
k = 0:(N - 1);

X = [5, 6, 1, 2, 9];

// Khoi phuc x(n) = IDFT{X(k)}
x = ifft(X);

// Tinh g(n) = W_5^(-2n) * x(n) = exp(j * 2*pi*2*n / 5) * x(n)
W5_neg2n = exp(%i * (2 * %pi / N) * 2 * n);
g = x .* W5_neg2n;

// Tinh G(k) = DFT{g(n)}
G_fft = fft(g);
G_theory = [2, 9, 5, 6, 1];
err = max(abs(G_fft - G_theory));

// In ket qua ra Console
mprintf("Pho goc X(k)      : "); disp(X);
mprintf("Pho G(k) tu fft() : "); disp(real(G_fft));
mprintf("Pho G(k) ly thuyet: "); disp(G_theory);
mprintf("Sai so lon nhat   : %e\n", err);

// --- Ve do thi so sanh X(k) va G(k) ---
figure(1);

subplot(2, 1, 1);
plot2d3('gnn', k, X);
plot(k, X, 'bo');
xtitle('Phổ gốc X(k)', 'k', 'X(k)');
gca().data_bounds = [-0.5, 0; 4.5, 11];
xgrid();

subplot(2, 1, 2);
plot2d3('gnn', k, real(G_fft));
plot(k, real(G_fft), 'ro');
xtitle('Phổ dịch vòng G(k) = X((k - 2))_5 kiểm chứng bằng FFT', 'k', 'G(k)');
gca().data_bounds = [-0.5, 0; 4.5, 11];
xgrid();

