// ====================================================================
// Lab 7 - Exercise 7: Tinh tich chap tuyen tinh bang FFT (Zero-Padding)
// Doi chieu voi ham convol() cua Scilab
// ====================================================================
clear;
clc;
clf;

// --------------------------------------------------------------------
// Ham tinh tich chap tuyen tinh bang FFT va zero-padding
// --------------------------------------------------------------------
function y = linconv_fft(x, h)
    L = length(x);
    M = length(h);
    N_lin = L + M - 1;
    // Chon kich thuoc FFT la luy thua cua 2 >= N_lin (toi uu Radix-2)
    N_fft = 2^ceil(log2(N_lin));
    
    x_pad = [x, zeros(1, N_fft - L)];
    h_pad = [h, zeros(1, N_fft - M)];
    
    Y = fft(x_pad) .* fft(h_pad);
    y_full = ifft(Y);
    y = real(y_full(1:N_lin)); // Cat lay dung L + M - 1 mau
endfunction

// --------------------------------------------------------------------
// Bo test 1: Vi du 7.3.1 trong giao trinh
// --------------------------------------------------------------------
x1 = [1, 2, 2, 1];
h1 = [1, 2, 3];
y1_fft  = linconv_fft(x1, h1);
y1_conv = convol(x1, h1);
err1 = max(abs(y1_fft - y1_conv));

mprintf("=== BO TEST 1 (Vi du 7.3.1) ===\n");
mprintf("linconv_fft : "); disp(y1_fft);
mprintf("convol      : "); disp(y1_conv);
mprintf("Sai so max  : %e\n\n", err1);

// --------------------------------------------------------------------
// Bo test 2: Hai chuoi ngau nhien khac do dai (L = 25, M = 14)
// --------------------------------------------------------------------
rand("seed", 0); // Co dinh seed de ket qua on dinh khi chay lai
x2 = rand(1, 25);
h2 = rand(1, 14);
y2_fft  = linconv_fft(x2, h2);
y2_conv = convol(x2, h2);
err2_vec = abs(y2_fft - y2_conv);
err2_max = max(err2_vec);

mprintf("=== BO TEST 2 (L = 25, M = 14 -> N_lin = %d) ===\n", length(y2_conv));
mprintf("Sai so max  : %e\n", err2_max);

// --------------------------------------------------------------------
// Ve do thi doi chieu bo test 2
// --------------------------------------------------------------------
n2 = 0:(length(y2_conv) - 1);
figure(1);

// Subplot 1: Ket qua linconv_fft
subplot(3, 1, 1);
plot2d3('gnn', n2, y2_fft);
plot(n2, y2_fft, 'bo');
xtitle('Tích chập tuyến tính dùng FFT + Zero-padding: linconv_fft(x2, h2)', 'n', 'Biên độ');
gca().data_bounds = [-1, -0.5; max(n2) + 1, max(y2_fft) + 1];
xgrid();

// Subplot 2: Ket qua convol()
subplot(3, 1, 2);
plot2d3('gnn', n2, y2_conv);
plot(n2, y2_conv, 'ro');
xtitle('Tích chập tuyến tính chuẩn của Scilab: convol(x2, h2)', 'n', 'Biên độ');
gca().data_bounds = [-1, -0.5; max(n2) + 1, max(y2_conv) + 1];
xgrid();

// Subplot 3: Sai so tuyet doi
subplot(3, 1, 3);
plot2d3('gnn', n2, err2_vec);
plot(n2, err2_vec, 'mo');
xtitle('Sai số tuyệt đối |linconv_fft - convol|', 'n', 'Sai số');
gca().data_bounds = [-1, -1e-14; max(n2) + 1, max(1e-14, err2_max * 2)];
xgrid();
