clear; clc; clf();

// Truc tan so w va truc thoi gian roi rac n
w = linspace(-%pi, %pi, 1000);
n = -20:20;
n_nonzero = n(n <> 0);

// Tham so mau cho cau (a) va (c)
w0 = %pi / 3;
dw = %pi / 6;

// --- CAU (a): Bo loc thong cao ly tuong ---
Xa = bool2s(abs(w) > w0);
xa = zeros(n);
xa(n == 0) = 1 - w0 / %pi;
xa(n <> 0) = -sin(w0 * n_nonzero) ./ (%pi * n_nonzero);

// --- CAU (b): X(w) = cos^2(w) ---
Xb = (cos(w)).^2;
xb = zeros(n);
xb(n == -2) = 0.25;
xb(n == 0)  = 0.5;
xb(n == 2)  = 0.25;

// --- CAU (c): Bo loc thong dai ly tuong ---
Xc = bool2s(abs(w) >= (w0 - dw/2) & abs(w) <= (w0 + dw/2));
xc = zeros(n);
xc(n == 0) = dw / %pi;
xc(n <> 0) = (2 * cos(w0 * n_nonzero) .* sin((dw/2) * n_nonzero)) ./ (%pi * n_nonzero);

// --- CAU (d): Pho bac thang Fig. P4.10 ---
Xd = bool2s(abs(w) <= %pi/8) + bool2s(abs(w) <= 3*%pi/8) + ...
     bool2s(abs(w) >= 6*%pi/8) + bool2s(abs(w) >= 7*%pi/8);
xd = zeros(n);
xd(n == 0) = 7 / 8;
xd(n <> 0) = (sin((%pi/8)*n_nonzero) + sin((3*%pi/8)*n_nonzero) - ...
              sin((6*%pi/8)*n_nonzero) - sin((7*%pi/8)*n_nonzero)) ./ (%pi * n_nonzero);

// Danh sach du lieu de ve vong lap
spectra = list(Xa, Xb, Xc, Xd);
signals = list(xa, xb, xc, xd);
titles_w = [
    "(a) Pho thong cao X(w) (w0 = pi/3)",
    "(b) Pho X(w) = cos^2(w)",
    "(c) Pho thong dai X(w) (w0 = pi/3, dw = pi/6)",
    "(d) Pho bac thang X(w) (Fig. P4.10)"
];
titles_n = [
    "(a) Tin hieu x(n) = delta(n) - sin(w0*n)/(pi*n)",
    "(b) Tin hieu x(n) = {0.25, 0, 0.5, 0, 0.25}",
    "(c) Tin hieu x(n) = 2*cos(w0*n)*sin(dw*n/2)/(pi*n)",
    "(d) Tin hieu x(n) tuong ung Fig. P4.10"
];

f = gcf();
f.figure_size = [1100, 900];

for idx = 1:4
    // Cot 1: Mien tan so X(w)
    subplot(4, 2, (idx - 1)*2 + 1);
    plot(w, spectra(idx), 'b-', 'LineWidth', 1.8);
    title(titles_w(idx));
    xlabel("w (rad/mau)");
    ylabel("X(w)");
    ax_w = gca();
    ax_w.data_bounds = [-%pi, -0.1; %pi, max(spectra(idx))*1.2];
    xgrid();

    // Cot 2: Mien thoi gian x(n)
    subplot(4, 2, (idx - 1)*2 + 2);
    plot2d3(n, signals(idx));
    plot(n, signals(idx), 'ro', 'MarkerSize', 3);
    title(titles_n(idx));
    xlabel("n");
    ylabel("x(n)");
    ymin = min(signals(idx));
    ymax = max(signals(idx));
    margin = (ymax - ymin) * 0.15;
    ax_n = gca();
    ax_n.data_bounds = [-21, ymin - margin; 21, ymax + margin];
    xgrid();
end
