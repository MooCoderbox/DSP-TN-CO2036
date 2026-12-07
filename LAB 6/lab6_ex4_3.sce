// ================================================================
// DIGITAL SIGNAL PROCESSING - LAB 6
// ADDITIONAL EXERCISE 4.3: TRIANGULAR PULSE & PERIODIC SAMPLING
// ================================================================

clear;
clc;

mprintf("\n========== EXERCISE 4.3: FOURIER SERIES VS CTFT ==========\n");

// Parameters (Tp >= 2*tau)
tau = 1.0;
Tp  = 4.0;

// Continuous frequency axis
F = linspace(-3, 3, 1201);

// (a) Continuous spectrum: Xa(F) = tau * [sin(pi*F*tau)/(pi*F*tau)]^2
Xa      = tau * (sinc(%pi * F * tau) .^ 2);
envCont = (1 / Tp) * Xa;
phaseXa = zeros(1, length(F));

// (b) Discrete Fourier series coefficients of xp(t) with period Tp
kVec = -12:12;
Fk   = kVec / Tp;
ckTheory = (tau / Tp) * (sinc(%pi * kVec * tau / Tp) .^ 2);

// (c) Verify ck = (1/Tp) * Xa(k/Tp) and verify against numerical integration
ckFromXa = (1 / Tp) * tau * (sinc(%pi * Fk * tau) .^ 2);

tPeriod = linspace(-Tp / 2, Tp / 2, 4001);
xpOne   = max(0, 1 - abs(tPeriod) / tau);
ckNum   = zeros(1, length(kVec));
for idx = 1:length(kVec)
    integrand = xpOne .* exp(-%i * 2 * %pi * kVec(idx) * tPeriod / Tp);
    ckNum(idx) = (1 / Tp) * (inttrap(tPeriod, real(integrand)) + ..
                             %i * inttrap(tPeriod, imag(integrand)));
end

errRelation = max(abs(ckTheory - ckFromXa));
errNum      = max(abs(ckTheory - ckNum));

mprintf("Parameters: tau = %.1f, Tp = %.1f (F0 = %.2f Hz)\n", tau, Tp, 1 / Tp);
mprintf("Max |ck - (1/Tp)*Xa(k/Tp)| = %.12e\n", errRelation);
mprintf("Max |ck - ck_num|          = %.12e\n", errNum);

if max([errRelation, errNum]) < 1d-6 then
    mprintf("PASS: Identity ck = (1/Tp)*Xa(k/Tp) verified.\n");
else
    mprintf("FAIL: Verification error exceeds threshold.\n");
end

// ================================================================
// DISPLAY SIGNAL, ENVELOPE COMPARISON & PHASE IN ONE WINDOW
// ================================================================

scf(403);
clf();

f = gcf();
f.name = "Lab 6 - Exercise 4.3: Continuous Envelope (1/Tp)Xa(F) vs Discrete ck";
f.figure_size = [1050, 820];

// ---------------- Plot 1: Periodic signal xp(t) -----------------
tWave = linspace(-1.5 * Tp, 1.5 * Tp, 1501);
tMod  = pmodulo(tWave + Tp / 2, Tp) - Tp / 2;
xpWave = max(0, 1 - abs(tMod) / tau);

subplot(3, 1, 1);
plot(tWave, xpWave, "b-");
e1 = gce(); e1.children.thickness = 2;
xgrid();
xtitle("Periodic Triangular Pulse Train xp(t) (tau = 1, Tp = 4)", "t", "xp(t)");

// ---------------- Plot 2: (1/Tp)Xa(F) vs ck ---------------------
subplot(3, 1, 2);
a = gca(); a.auto_clear = "off";
plot(F, envCont, "b-");
eEnv = gce(); eEnv.children.thickness = 2;
plot2d3(Fk, ckTheory, style=5);
eStem = gce(); eStem.children.thickness = 2;
plot(Fk, ckTheory, "ro");
plot([min(F), max(F)], [0, 0], "k-");
a.auto_clear = "on";
xgrid();
xtitle("Continuous Envelope (1/Tp)*Xa(F) vs Fourier Series Coefficients ck", "F (Hz)", "Amplitude");
legend(["(1/Tp) * Xa(F)", "ck at F = k/Tp"], 1);

// ---------------- Plot 3: Phase spectrum ------------------------
subplot(3, 1, 3);
plot(F, phaseXa, "g-");
e3 = gce(); e3.children.thickness = 2;
a = gca(); a.data_bounds = [min(F), -1; max(F), 1];
xgrid();
xtitle("Phase Spectrum angle(Xa(F)) = 0", "F (Hz)", "Phase (rad)");
