// ====================================================================
// Lab 7 - Exercise 1: Kiem chung tinh DFT bang tay voi ham fft()
// ====================================================================
clear;
clc;
clf;

// --- Cau (a): Tin hieu 2 diem ---
x1 = [20, 5];
X1_fft = fft(x1);
X1_hand = [25, 15];
err1 = max(abs(X1_fft - X1_hand));

// --- Cau (b): Tin hieu 4 diem ---
x2 = [3, 2, 5, 1];
X2_fft = fft(x2);
X2_hand = [11, -2 - %i, 5, -2 + %i];
err2 = max(abs(X2_fft - X2_hand));

// Kiem chung dinh ly Parseval cho cau (b)
E_time = sum(abs(x2).^2);
E_freq = sum(abs(X2_fft).^2) / length(x2);

// In ket qua ra Console
mprintf("=== CAU (a): x1 = [20, 5] ===\n");
mprintf("X1 (fft)  : "); disp(X1_fft);
mprintf("X1 (hand) : "); disp(X1_hand);
mprintf("Sai so max: %e\n\n", err1);

mprintf("=== CAU (b): x2 = [3, 2, 5, 1] ===\n");
mprintf("X2 (fft)  : "); disp(X2_fft);
mprintf("X2 (hand) : "); disp(X2_hand);
mprintf("Sai so max: %e\n", err2);
mprintf("Parseval  : E_time = %.4f | E_freq = %.4f\n", E_time, E_freq);

// --- Ve do thi ---
figure(1);

// Subplot 1: Pho bien do cau (a)
k1 = 0:(length(x1) - 1);
subplot(3, 1, 1);
plot2d3('gnn', k1, abs(X1_fft));
plot(k1, abs(X1_fft), 'bo');
xtitle('Câu (a): Phổ biên độ |X_1(k)| của x_1 = [20, 5]', 'k', '|X_1(k)|');
gca().data_bounds = [-0.5, 0; 1.5, 30];
xgrid();

// Subplot 2: Pho bien do cau (b)
k2 = 0:(length(x2) - 1);
subplot(3, 1, 2);
plot2d3('gnn', k2, abs(X2_fft));
plot(k2, abs(X2_fft), 'ro');
xtitle('Câu (b): Phổ biên độ |X_2(k)| của x_2 = [3, 2, 5, 1]', 'k', '|X_2(k)|');
gca().data_bounds = [-0.5, 0; 3.5, 13];
xgrid();

// Subplot 3: Pho pha cau (b)
phase2 = atan(imag(X2_fft), real(X2_fft));
subplot(3, 1, 3);
plot2d3('gnn', k2, phase2);
plot(k2, phase2, 'mo');
xtitle('Câu (b): Phổ pha \angle X_2(k) (rad)', 'k', 'Pha (rad)');
gca().data_bounds = [-0.5, -%pi - 0.5; 3.5, %pi + 0.5];
xgrid();


