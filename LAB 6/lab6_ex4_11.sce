// ================================================================
// DIGITAL SIGNAL PROCESSING - LAB 6
// ADDITIONAL EXERCISE 4.11: SYMMETRY PROPERTIES OF DTFT
// ================================================================

clear;
clc;

mprintf("\n========== EXERCISE 4.11: Y(w) = X_I(w) + X_R(w)*e^(j2w) ==========\n");

// Given x(n) = {1, 0, -1, 2(origin), 3} for n in [-3, 1]
// Work on symmetric support n in [-5, 5] to accommodate shift x_e(n + 2)
nFull = -5:5;
xFull = zeros(1, length(nFull));
// Map n = -3..1 -> indices 3..7
xFull(3:7) = [1, 0, -1, 2, 3];

// ----------------------------------------------------------------
// METHOD 1: ANALYTICAL TIME-DOMAIN DECOMPOSITION
// x_e(n) = 0.5*[x(n) + x(-n)], x_o(n) = 0.5*[x(n) - x(-n)]
// y(n)   = x_e(n + 2) - j * x_o(n)
// ----------------------------------------------------------------
xFlip = xFull($:-1:1);
xe    = 0.5 * (xFull + xFlip);
xo    = 0.5 * (xFull - xFlip);

// Shift xe(n) left by 2 samples to obtain xe(n + 2)
xeShift = zeros(1, length(nFull));
xeShift(1:$-2) = xe(3:$);

yFull = xeShift - %i * xo;

// Extract non-zero support n in [-5, 3] (indices 1..9)
nY = -5:3;
y  = yFull(1:9);

// ----------------------------------------------------------------
// METHOD 2: FREQUENCY-DOMAIN VERIFICATION
// ----------------------------------------------------------------
w = linspace(-%pi, %pi, 1001);
X = xFull * exp(-%i * (nFull' * w));
XR = real(X);
XI = imag(X);

YDef    = XI + XR .* exp(%i * 2 * w);
YFromY  = y * exp(-%i * (nY' * w));
errFreq = max(abs(YDef - YFromY));

mprintf("\nSamples of y(n) for n = -5..3:\n");
mprintf("  n |   Re{y(n)} |   Im{y(n)}\n");
mprintf("----|------------|-----------\n");
for k = 1:length(nY)
    mprintf(" %2d | %10.2f | %9.2f\n", nY(k), real(y(k)), imag(y(k)));
end

mprintf("\nMax frequency-domain error |Y_def(w) - DTFT{y(n)}| = %.12e\n", errFreq);
if errFreq < 1d-10 then
    mprintf("PASS: Complex sequence y(n) verified against Y(w).\n");
else
    mprintf("FAIL: Verification error exceeds threshold.\n");
end

// ================================================================
// DISPLAY Re{y(n)} AND Im{y(n)} IN ONE WINDOW
// ================================================================

scf(411);
clf();

f = gcf();
f.name = "Lab 6 - Exercise 4.11: Real and Imaginary Parts of y(n)";
f.figure_size = [1000, 720];

// ---------------- Plot 1: Re{y(n)} ------------------------------
subplot(2, 1, 1);
a = gca(); a.auto_clear = "off";
plot2d3(nY, real(y), style=2);
e1 = gce(); e1.children.thickness = 2;
plot(nY, real(y), "bo");
plot([min(nY) - 0.5, max(nY) + 0.5], [0, 0], "k-");
a.auto_clear = "on";
a.data_bounds = [-5.5, -0.5; 3.5, 2.5];
xgrid();
xtitle("Real Part Re{y(n)} = x_e(n + 2) (even symmetry around n = -2)", "n", "Re{y(n)}");

// ---------------- Plot 2: Im{y(n)} ------------------------------
subplot(2, 1, 2);
a = gca(); a.auto_clear = "off";
plot2d3(nY, imag(y), style=5);
e2 = gce(); e2.children.thickness = 2;
plot(nY, imag(y), "ro");
plot([min(nY) - 0.5, max(nY) + 0.5], [0, 0], "k-");
a.auto_clear = "on";
a.data_bounds = [-5.5, -2.5; 3.5, 2.5];
xgrid();
xtitle("Imaginary Part Im{y(n)} = -x_o(n) (odd symmetry around n = 0)", "n", "Im{y(n)}");
