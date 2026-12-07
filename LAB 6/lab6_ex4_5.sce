// ================================================================
// DIGITAL SIGNAL PROCESSING - LAB 6
// ADDITIONAL EXERCISE 4.5: POWER DENSITY SPECTRUM & AVERAGE POWER
// ================================================================

clear;
clc;

mprintf("\n========== EXERCISE 4.5: MULTIHARMONIC SIGNAL PSD ==========\n");

// x(n) = 2 + 2*cos(pi*n/4) + cos(pi*n/2) + 0.5*cos(3*pi*n/4)
// Fundamental period N = 8, w0 = pi/4
N = 8;
nPeriod = 0:(N - 1);
xPeriod = 2 + 2 * cos(%pi * nPeriod / 4) + cos(%pi * nPeriod / 2) + ..
          0.5 * cos(3 * %pi * nPeriod / 4);

// Analytical DTFS coefficients on k in [-3, 4] (w_k in (-pi, pi])
kIdx     = -3:4;
wIdx     = kIdx * (%pi / 4);
ckTheory = [0.25, 0.5, 1.0, 2.0, 1.0, 0.5, 0.25, 0.0];
psdTheory = abs(ckTheory) .^ 2;

// Numerical DTFS via FFT: c_k = (1/N) * sum_{n=0}^{N-1} x(n) e^{-j 2*pi*k*n/N}
ckFft = fft(xPeriod) / N;
// Map k in [-3, 4] to 1-based Scilab indices of ckFft (k=0 -> idx 1)
fftMap = pmodulo(kIdx, N) + 1;
ckNum  = real(ckFft(fftMap));

// Average power & Parseval check
PxTheory = 53 / 8;
PxTime   = mean(abs(xPeriod) .^ 2);
PxFreq   = sum(abs(ckNum) .^ 2);
errCk    = max(abs(ckTheory - ckNum));

mprintf("Max |ck_theory - ck_fft|       = %.12e\n", errCk);
mprintf("Analytical power Px = 53/8     = %.6f\n", PxTheory);
mprintf("Time-domain average power      = %.6f\n", PxTime);
mprintf("Frequency-domain Parseval sum  = %.6f\n", PxFreq);

if max([errCk, abs(PxTheory - PxTime), abs(PxTheory - PxFreq)]) < 1d-10 then
    mprintf("PASS: DTFS coefficients and average power verified.\n");
else
    mprintf("FAIL: Verification error exceeds threshold.\n");
end

// ================================================================
// DISPLAY SIGNAL x(n) AND PSD Sxx(w) IN ONE WINDOW
// ================================================================

scf(405);
clf();

f = gcf();
f.name = "Lab 6 - Exercise 4.5: Discrete Signal x(n) and PSD Sxx(w)";
f.figure_size = [1000, 720];

// ---------------- Plot 1: x(n) (two periods) --------------------
nPlot = 0:16;
xPlot = 2 + 2 * cos(%pi * nPlot / 4) + cos(%pi * nPlot / 2) + ..
        0.5 * cos(3 * %pi * nPlot / 4);

subplot(2, 1, 1);
a = gca(); a.auto_clear = "off";
plot2d3(nPlot, xPlot, style=2);
e1 = gce(); e1.children.thickness = 2;
plot(nPlot, xPlot, "bo");
plot([-0.5, 16.5], [0, 0], "k-");
a.auto_clear = "on";
xgrid();
xtitle("Periodic Signal x(n) = 2 + 2cos(pi*n/4) + cos(pi*n/2) + 0.5cos(3*pi*n/4)", "n", "x(n)");

// ---------------- Plot 2: PSD Sxx(w) ----------------------------
// Include w = -pi (k = -4, value = 0) for symmetric [-pi, pi] display
wDisp   = [-%pi, wIdx];
psdDisp = [0, psdTheory];

subplot(2, 1, 2);
a = gca(); a.auto_clear = "off";
plot2d3(wDisp, psdDisp, style=5);
e2 = gce(); e2.children.thickness = 2;
plot(wDisp, psdDisp, "ro");
plot([-%pi - 0.3, %pi + 0.3], [0, 0], "k-");
a.auto_clear = "on";
a.data_bounds = [-%pi - 0.3, -0.2; %pi + 0.3, 4.5];
xgrid();
xtitle("Power Density Spectrum Sxx(w) on [-pi, pi]", "w (rad)", "|ck|^2");
