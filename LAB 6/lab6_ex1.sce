// ================================================================
// DIGITAL SIGNAL PROCESSING - LAB 6
// EXERCISE 1: CONTINUOUS-TIME FOURIER TRANSFORM (CTFT)
// ================================================================

clear;
clc;

mprintf("\n========== EXERCISE 1: CTFT OF CONTINUOUS SIGNALS ==========\n");

// Parameters
tau = 2.0;
w0  = 3.0;

// Frequency axis
w = linspace(-10, 10, 1001);

// ----------------------------------------------------------------
// PART A: Triangular pulse x1(t) = 1 - |t|/tau, |t| <= tau
// X1(jw) = tau * [sin(w*tau/2) / (w*tau/2)]^2 = tau * sinc(w*tau/2)^2
// (Note: In Scilab, sinc(x) = sin(x)/x)
// ----------------------------------------------------------------
X1Theory = tau * (sinc(w * tau / 2) .^ 2);

// Numerical verification via trapezoidal integration at test frequencies
tGrid = linspace(-tau, tau, 2001);
x1Grid = 1 - abs(tGrid) / tau;
wTest = [-6, -2, 0, 1.5, 4.5];
X1NumTest = zeros(1, length(wTest));
for k = 1:length(wTest)
    integrand = x1Grid .* exp(-%i * wTest(k) * tGrid);
    X1NumTest(k) = inttrap(tGrid, real(integrand)) + %i * inttrap(tGrid, imag(integrand));
end
X1TheoryTest = tau * (sinc(wTest * tau / 2) .^ 2);
err1 = max(abs(X1NumTest - X1TheoryTest));

mprintf("(a) Triangular pulse (tau = %.1f): max |X1_num - X1_theory| = %.12e\n", tau, err1);
if err1 < 1d-5 then
    mprintf("PASS: Analytical CTFT of x1(t) matches numerical integration.\n");
else
    mprintf("FAIL: Verification error exceeds threshold.\n");
end

// ----------------------------------------------------------------
// PART B: Complex exponential x2(t) = exp(j * w0 * t)
// X2(jw) = 2*pi * delta(w - w0)
// ----------------------------------------------------------------
mprintf("(b) Complex exponential (w0 = %.1f): X2(jw) = 2*pi * delta(w - %.1f), weight = %.4f\n", ..
        w0, w0, 2 * %pi);

// ================================================================
// DISPLAY AMPLITUDE SPECTRA IN ONE WINDOW
// ================================================================

scf(1);
clf();

f = gcf();
f.name = "Lab 6 - Exercise 1: Amplitude Spectra of x1(t) and x2(t)";
f.figure_size = [1200, 500];

// ---------------- Plot 1: |X1(jw)| ------------------------------
subplot(1, 2, 1);
a = gca(); a.auto_clear = "off";
plot(w, abs(X1Theory), "b-");
e1 = gce(); e1.children.thickness = 2;
plot([min(w), max(w)], [0, 0], "k-");
a.auto_clear = "on";
xgrid();
xtitle("(a) Amplitude Spectrum |X1(jw)| (tau = 2)", "w (rad/s)", "|X1(jw)|");

// ---------------- Plot 2: |X2(jw)| ------------------------------
subplot(1, 2, 2);
a = gca(); a.auto_clear = "off";
plot([-10, 10], [0, 0], "b-");
eBase = gce(); eBase.children.thickness = 2;
plot2d3([w0], [2 * %pi], style=5);
eImp = gce(); eImp.children.thickness = 3;
plot([w0], [2 * %pi], "r^");
xstring(w0 + 0.4, 2 * %pi - 0.5, "2*pi * delta(w - w0)");
a.auto_clear = "on";
a.data_bounds = [-10, -0.5; 10, 7.5];
xgrid();
xtitle("(b) Amplitude Spectrum |X2(jw)| = 2*pi*delta(w - w0) (w0 = 3)", "w (rad/s)", "|X2(jw)|");
