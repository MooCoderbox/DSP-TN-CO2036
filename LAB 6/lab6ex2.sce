clear; clc; clf();

w = linspace(-%pi, %pi, 1000);

// 1. x1(n) = u(n) - u(n-6)
n1 = -15:15;
x1 = bool2s(n1 >= 0) - bool2s(n1 >= 6);
X1 = zeros(w);
for k = 1:length(n1)
    X1 = X1 + x1(k) * exp(-%i * w * n1(k));
end

// 2. x2(n) = 2^n * u(-n)
n2 = -15:15;
x2 = (2 .^ n2) .* bool2s(n2 <= 0);
X2 = zeros(w);
for k = 1:length(n2)
    X2 = X2 + x2(k) * exp(-%i * w * n2(k));
end

// 3. x3(n) = (1/4)^n * u(n+4)
n3 = -15:15;
x3 = ((0.25) .^ n3) .* bool2s(n3 >= -4);
X3 = zeros(w);
for k = 1:length(n3)
    X3 = X3 + x3(k) * exp(-%i * w * n3(k));
end

// 4. x4(n) = 2 - n/2 voi |n| <= 40, = 0 voi |n| > 4 (Thuận theo lỗi đề thầy)
n4 = -45:45;
x4 = (2 - 0.5 * n4) .* bool2s(abs(n4) <= 40);
X4 = zeros(w);
for k = 1:length(n4)
    X4 = X4 + x4(k) * exp(-%i * w * n4(k));
end

// 5. x5(n) = |a|^n * sin(w0*n), |a| < 1 (Thuận theo đề thầy: số mũ là n, không có |n|)
a = 0.6;
w0 = %pi / 3;
n5 = -10:15; // Giới hạn n âm vì |a|^n phân kỳ khi n -> -inf
x5 = (abs(a) .^ n5) .* sin(w0 * n5);
X5 = zeros(w);
for k = 1:length(n5)
    X5 = X5 + x5(k) * exp(-%i * w * n5(k));
end

n_list = list(n1, n2, n3, n4, n5);
signals = list(x1, x2, x3, x4, x5);
spectra = list(X1, X2, X3, X4, X5);
titles = ["x1(n)", "x2(n)", "x3(n)", "x4(n)", "x5(n)"];

f = gcf();
f.figure_size = [1200, 900];

for idx = 1:5
    curr_n = n_list(idx);
    
    // Cot 1: Mien thoi gian
    subplot(5, 3, (idx - 1)*3 + 1);
    plot2d3(curr_n, signals(idx));
    plot(curr_n, signals(idx), 'ro', 'MarkerSize', 3);
    title(titles(idx) + " - Time Domain");
    xlabel("n"); ylabel("Amplitude");
    xgrid();

    // Cot 2: Pho bien do
    subplot(5, 3, (idx - 1)*3 + 2);
    plot(w, abs(spectra(idx)), 'b-', 'LineWidth', 1.5);
    title("|" + titles(idx) + "(e^{jw})| - Magnitude");
    xlabel("w (rad/sample)"); ylabel("Magnitude");
    a_ax = gca(); a_ax.data_bounds = [-%pi, 0; %pi, max(abs(spectra(idx)))*1.1];
    xgrid();

    // Cot 3: Pho pha
    subplot(5, 3, (idx - 1)*3 + 3);
    plot(w, atan(imag(spectra(idx)), real(spectra(idx))), 'g-', 'LineWidth', 1.5);
    title("Phase of " + titles(idx) + "(e^{jw})");
    xlabel("w (rad/sample)"); ylabel("Phase (rad)");
    a_ax = gca(); a_ax.data_bounds = [-%pi, -%pi; %pi, %pi];
    xgrid();
end
