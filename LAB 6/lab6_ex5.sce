// ================================================================
// DIGITAL SIGNAL PROCESSING - LAB 6
// EXERCISE 5: LTI SYSTEM RESPONSE VIA FOURIER TRANSFORM
// ================================================================

clear;
clc;

mprintf("\n========== EXERCISE 5: LTI SYSTEM IN FREQUENCY DOMAIN ==========\n");

w = linspace(-%pi, %pi, 1001);

// Analytical frequency responses
// x(n) = (0.5)^n u(n)        -> X(e^jw) = 1 / (1 - 0.5*e^(-jw))
// h(n) = delta(n)+delta(n-1) -> H(e^jw) = 1 + e^(-jw)
// Y(e^jw) = X(e^jw) * H(e^jw) = (1 + e^(-jw)) / (1 - 0.5*e^(-jw))
X = 1 ./ (1 - 0.5 * exp(-%i * w));
H = 1 + exp(-%i * w);
Y = X .* H;

// ----------------------------------------------------------------
// TIME-DOMAIN VERIFICATION: y(n) = -2*delta(n) + 3*(0.5)^n * u(n)
// ----------------------------------------------------------------
N = 40;
n = 0:N;
x = 0.5 .^ n;
h = [1, 1];

yConv   = convol(x, h);
yConv   = yConv(1:length(n));
yTheory = -2 * bool2s(n == 0) + 3 * (0.5 .^ n);

errTime = max(abs(yTheory - yConv));
YNum    = yTheory * exp(-%i * (n' * w));
errFreq = max(abs(Y - YNum));

mprintf("First 6 samples of y(n): ");
disp(yTheory(1:6));
mprintf("Max time-domain error |y_theory - convol| = %.12e\n", errTime);
mprintf("Max freq-domain error |Y_theory - Y_num|  = %.12e\n", errFreq);

if max([errTime, errFreq]) < 1d-10 then
    mprintf("PASS: Time-domain output and frequency-domain product verified.\n");
else
    mprintf("FAIL: Verification error exceeds threshold.\n");
end

// ================================================================
// DISPLAY X, H, Y SPECTRA IN ONE WINDOW (3 x 2 GRID)
// ================================================================

scf(5);
clf();

f = gcf();
f.name = "Lab 6 - Exercise 5: Spectra of X(e^jw), H(e^jw), and Y(e^jw)";
f.figure_size = [1200, 880];

// --- Row 1: X(e^jw) ---
subplot(3, 2, 1);
plot(w, abs(X), "b-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("Input Amplitude Spectrum |X(e^jw)|", "w (rad)", "|X(e^jw)|");

subplot(3, 2, 2);
plot(w, atan(imag(X), real(X)), "r-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("Input Phase Spectrum angle(X(e^jw))", "w (rad)", "Phase (rad)");

// --- Row 2: H(e^jw) ---
subplot(3, 2, 3);
plot(w, abs(H), "g-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("System Amplitude Response |H(e^jw)|", "w (rad)", "|H(e^jw)|");

subplot(3, 2, 4);
plot(w, atan(imag(H), real(H)), "m-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("System Phase Response angle(H(e^jw))", "w (rad)", "Phase (rad)");

// --- Row 3: Y(e^jw) ---
subplot(3, 2, 5);
plot(w, abs(Y), "b-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("Output Amplitude Spectrum |Y(e^jw)| = |X|*|H|", "w (rad)", "|Y(e^jw)|");

subplot(3, 2, 6);
plot(w, atan(imag(Y), real(Y)), "r-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("Output Phase Spectrum angle(Y(e^jw))", "w (rad)", "Phase (rad)");
