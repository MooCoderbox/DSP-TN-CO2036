// ================================================================
// DIGITAL SIGNAL PROCESSING - LAB 6
// ADDITIONAL EXERCISE 4.9: DTFT SPECTRA FOR PARTS (a), (f), (g)
// ================================================================

clear;
clc;

mprintf("\n========== EXERCISE 4.9: DTFT PARTS (a), (f), (g) ==========\n");

w = linspace(-%pi, %pi, 1001);

// ----------------------------------------------------------------
// PART (a): x(n) = u(n) - u(n-6)
// Xa(e^jw) = exp(-j*2.5*w) * sin(3w) / sin(w/2)
// ----------------------------------------------------------------
na = 0:5;
xa = ones(1, 6);
XaNum = xa * exp(-%i * (na' * w));

XaTheory = zeros(1, length(w));
for k = 1:length(w)
    if abs(sin(w(k) / 2)) < 1d-12 then
        XaTheory(k) = 6;
    else
        XaTheory(k) = exp(-%i * 2.5 * w(k)) * (sin(3 * w(k)) / sin(w(k) / 2));
    end
end
errA = max(abs(XaTheory - XaNum));

// ----------------------------------------------------------------
// PART (f): x(n) = 2 - 0.5*n, |n| <= 4
// Xf(e^jw) = 2*sin(4.5w)/sin(0.5w) + j*[sin(w)+2sin(2w)+3sin(3w)+4sin(4w)]
// ----------------------------------------------------------------
nf = -4:4;
xf = 2 - 0.5 * nf;
XfNum = xf * exp(-%i * (nf' * w));

XfReal = zeros(1, length(w));
for k = 1:length(w)
    if abs(sin(w(k) / 2)) < 1d-12 then
        XfReal(k) = 18;
    else
        XfReal(k) = 2 * sin(4.5 * w(k)) / sin(0.5 * w(k));
    end
end
XfImag   = sin(w) + 2 * sin(2 * w) + 3 * sin(3 * w) + 4 * sin(4 * w);
XfTheory = XfReal + %i * XfImag;
errF = max(abs(XfTheory - XfNum));

// ----------------------------------------------------------------
// PART (g): x(n) = {-2, -1, 0, 1, 2} (n = -2..2)
// Xg(e^jw) = -j * [2*sin(w) + 4*sin(2w)]
// ----------------------------------------------------------------
ng = -2:2;
xg = [-2, -1, 0, 1, 2];
XgNum    = xg * exp(-%i * (ng' * w));
XgTheory = -%i * (2 * sin(w) + 4 * sin(2 * w));
errG     = max(abs(XgTheory - XgNum));

mprintf("(a) Max |Xa_theory - Xa_num| = %.12e\n", errA);
mprintf("(f) Max |Xf_theory - Xf_num| = %.12e\n", errF);
mprintf("(g) Max |Xg_theory - Xg_num| = %.12e\n", errG);

if max([errA, errF, errG]) < 1d-10 then
    mprintf("PASS: All three DTFT analytical expressions verified.\n");
else
    mprintf("FAIL: Verification error exceeds threshold.\n");
end

// Clean phase vectors (suppress floating-point noise near zero)
reA = real(XaTheory); imA = imag(XaTheory);
reA(abs(reA) < 1d-12) = 0; imA(abs(imA) < 1d-12) = 0;
phaseA = atan(imA, reA);

phaseF = atan(imag(XfTheory), real(XfTheory));

imG = imag(XgTheory);
imG(abs(imG) < 1d-12) = 0;
phaseG = atan(imG, zeros(1, length(w)));

// ================================================================
// DISPLAY ALL 6 PLOTS IN ONE WINDOW (3 x 2 GRID)
// ================================================================

scf(409);
clf();

f = gcf();
f.name = "Lab 6 - Exercise 4.9: Amplitude & Phase Spectra for (a), (f), (g)";
f.figure_size = [1200, 880];

// --- Row 1: Part (a) ---
subplot(3, 2, 1);
plot(w, abs(XaTheory), "b-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("(a) Amplitude Spectrum |Xa(e^jw)|", "w (rad)", "|Xa(e^jw)|");

subplot(3, 2, 2);
plot(w, phaseA, "r-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("(a) Phase Spectrum angle(Xa(e^jw))", "w (rad)", "Phase (rad)");

// --- Row 2: Part (f) ---
subplot(3, 2, 3);
plot(w, abs(XfTheory), "b-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("(f) Amplitude Spectrum |Xf(e^jw)|", "w (rad)", "|Xf(e^jw)|");

subplot(3, 2, 4);
plot(w, phaseF, "r-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("(f) Phase Spectrum angle(Xf(e^jw))", "w (rad)", "Phase (rad)");

// --- Row 3: Part (g) ---
subplot(3, 2, 5);
plot(w, abs(XgTheory), "b-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("(g) Amplitude Spectrum |Xg(e^jw)|", "w (rad)", "|Xg(e^jw)|");

subplot(3, 2, 6);
plot(w, phaseG, "r-");
e = gce(); e.children.thickness = 2;
xgrid();
xtitle("(g) Phase Spectrum angle(Xg(e^jw))", "w (rad)", "Phase (rad)");
