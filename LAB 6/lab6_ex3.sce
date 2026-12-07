// ================================================================
// DIGITAL SIGNAL PROCESSING - LAB 6
// EXERCISE 3: AMPLITUDE AND PHASE SPECTRA OF DISCRETE SIGNALS
// ================================================================

clear;
clc;

mprintf("\n========== EXERCISE 3: DTFT AMPLITUDE & PHASE SPECTRA ==========\n");

w = linspace(-%pi, %pi, 1001);

// ----------------------------------------------------------------
// PART A: x1(n) = (0.1)^n * u(n)
// X1(e^jw) = 1 / (1 - 0.1 * e^(-jw))
// ----------------------------------------------------------------
X1Theory = 1 ./ (1 - 0.1 * exp(-%i * w));

// Numerical DTFT verification (truncated at N = 50, 0.1^50 = 1e-50)
n1 = 0:50;
x1 = 0.1 .^ n1;
X1Num = x1 * exp(-%i * (n1' * w));
err1 = max(abs(X1Theory - X1Num));

// ----------------------------------------------------------------
// PART B: x2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3)
// X2(e^jw) = exp(-j*1.5*w) * sin(2w) / sin(w/2)
// ----------------------------------------------------------------
n2 = 0:3;
x2 = [1, 1, 1, 1];
X2Num = x2 * exp(-%i * (n2' * w));

// Closed-form evaluation with limit at w = 0
X2Theory = zeros(1, length(w));
for k = 1:length(w)
    if abs(sin(w(k) / 2)) < 1d-12 then
        X2Theory(k) = 4;
    else
        X2Theory(k) = exp(-%i * 1.5 * w(k)) * (sin(2 * w(k)) / sin(w(k) / 2));
    end
end
err2 = max(abs(X2Theory - X2Num));

mprintf("(a) Max |X1_theory - X1_num| = %.12e\n", err1);
mprintf("(b) Max |X2_theory - X2_num| = %.12e\n", err2);

if max([err1, err2]) < 1d-10 then
    mprintf("PASS: Both DTFT analytical expressions verified.\n");
else
    mprintf("FAIL: Verification error exceeds threshold.\n");
end

// Clean phase calculation
mag1   = abs(X1Theory);
phase1 = atan(imag(X1Theory), real(X1Theory));

mag2 = abs(X2Theory);
re2  = real(X2Theory); im2 = imag(X2Theory);
re2(abs(re2) < 1d-12) = 0; im2(abs(im2) < 1d-12) = 0;
phase2 = atan(im2, re2);

// ================================================================
// DISPLAY ALL 4 PLOTS IN ONE WINDOW (2 x 2 GRID)
// ================================================================

scf(3);
clf();

f = gcf();
f.name = "Lab 6 - Exercise 3: Amplitude and Phase Spectra";
f.figure_size = [1200, 750];

// --- (a) Magnitude ---
subplot(2, 2, 1);
plot(w, mag1, "b-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("(a) Amplitude Spectrum |X1(e^jw)|", "w (rad)", "|X1(e^jw)|");

// --- (a) Phase ---
subplot(2, 2, 2);
plot(w, phase1, "r-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("(a) Phase Spectrum angle(X1(e^jw))", "w (rad)", "Phase (rad)");

// --- (b) Magnitude ---
subplot(2, 2, 3);
plot(w, mag2, "b-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("(b) Amplitude Spectrum |X2(e^jw)|", "w (rad)", "|X2(e^jw)|");

// --- (b) Phase ---
subplot(2, 2, 4);
plot(w, phase2, "r-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("(b) Phase Spectrum angle(X2(e^jw))", "w (rad)", "Phase (rad)");
