// ================================================================
// DIGITAL SIGNAL PROCESSING - LAB 6
// ADDITIONAL EXERCISE 4.1: FULL-WAVE RECTIFIED SINUSOID & PARSEVAL
// ================================================================

clear;
clc;

mprintf("\n========== EXERCISE 4.1: RECTIFIED SINUSOID & PSD ==========\n");

// Parameters (normalized A = 1, tau = 1 -> Tp = tau, F0 = 1/tau)
A   = 1.0;
tau = 1.0;

// ----------------------------------------------------------------
// PART A & C: Fourier series coefficients ck and PSD |ck|^2
// ck = 2*A / (pi * (1 - 4*k^2))
// ----------------------------------------------------------------
kPlot = -5:5;
Fk    = kPlot / tau;
ckPlot = (2 * A) ./ (%pi * (1 - 4 * (kPlot .^ 2)));
psdPlot = abs(ckPlot) .^ 2;

// Numerical verification of ck via integration on [0, tau]
tPeriod  = linspace(0, tau, 4001);
xaPeriod = A * sin(%pi * tPeriod / tau);
ckNum    = zeros(1, length(kPlot));
for idx = 1:length(kPlot)
    integrand = xaPeriod .* exp(-%i * 2 * %pi * kPlot(idx) * tPeriod / tau);
    ckNum(idx) = (1 / tau) * (inttrap(tPeriod, real(integrand)) + ..
                              %i * inttrap(tPeriod, imag(integrand)));
end
errCk = max(abs(ckPlot - ckNum));

// ----------------------------------------------------------------
// PART B & D: Average power & Parseval's relation verification
// ----------------------------------------------------------------
PxTheory = (A ^ 2) / 2;
PxTime   = (1 / tau) * inttrap(tPeriod, xaPeriod .^ 2);

kLarge   = -1000:1000;
ckLarge  = (2 * A) ./ (%pi * (1 - 4 * (kLarge .^ 2)));
PxFreq   = sum(abs(ckLarge) .^ 2);

mprintf("Max |ck_theory - ck_num|              = %.12e\n", errCk);
mprintf("Analytical average power Px = A^2 / 2 = %.10f\n", PxTheory);
mprintf("Numerical time-domain power           = %.10f\n", PxTime);
mprintf("Parseval frequency-domain sum         = %.10f\n", PxFreq);
mprintf("DC component share |c0|^2 / Px        = %.2f%%\n", 100 * (4 / %pi^2) / 0.5);

if max([errCk, abs(PxTheory - PxTime), abs(PxTheory - PxFreq)]) < 1d-6 then
    mprintf("PASS: Fourier coefficients and Parseval relation verified.\n");
else
    mprintf("FAIL: Verification error exceeds threshold.\n");
end

// ================================================================
// DISPLAY WAVEFORM AND PSD IN ONE WINDOW
// ================================================================

scf(401);
clf();

f = gcf();
f.name = "Lab 6 - Exercise 4.1: Full-Wave Rectified Sinusoid and PSD";
f.figure_size = [1000, 720];

// ---------------- Plot 1: Waveform xa(t) ------------------------
tWave  = linspace(-tau, 2 * tau, 1501);
xaWave = A * abs(sin(%pi * tWave / tau));

subplot(2, 1, 1);
a = gca(); a.auto_clear = "off";
plot(tWave, xaWave, "b-");
e1 = gce(); e1.children.thickness = 2;
plot([min(tWave), max(tWave)], [0, 0], "k-");
a.auto_clear = "on";
a.data_bounds = [-tau, -0.1; 2 * tau, 1.2 * A];
xgrid();
xtitle("Full-Wave Rectified Sinusoid xa(t) = A |sin(pi*t/tau)| (A = 1, tau = 1)", "t", "xa(t)");

// ---------------- Plot 2: PSD Sxx(F) ----------------------------
subplot(2, 1, 2);
a = gca(); a.auto_clear = "off";
plot2d3(Fk, psdPlot, style=5);
e2 = gce(); e2.children.thickness = 2;
plot(Fk, psdPlot, "ro");
plot([min(Fk) - 0.5, max(Fk) + 0.5], [0, 0], "k-");
a.auto_clear = "on";
a.data_bounds = [min(Fk) - 0.5, -0.02; max(Fk) + 0.5, 0.48];
xgrid();
xtitle("Power Spectral Density Sxx(F) = sum |ck|^2 delta(F - k/tau)", "F (Hz)", "|ck|^2");
