// ================================================================
// DIGITAL SIGNAL PROCESSING - LAB 5
// EXERCISE 3: INVERSE Z-TRANSFORM AND ALL POSSIBLE ROCs
// ================================================================

clear;
clc;

// ----------------------------------------------------------------
// Helper function: draw Pole-Zero diagram + shaded ROC
// rocType: "exterior" (|z| > rInner)
//          "interior" (|z| < rOuter)
//          "annulus"  (rInner < |z| < rOuter)
// ----------------------------------------------------------------

function draw_pz_roc(zeroLoc, poleLoc, rocType, rInner, rOuter, figureTitle)

    theta = linspace(0, 2*%pi, 500);

    // Dynamic plotting range.
    rMax = 1.2;
    if rInner < %inf then rMax = max(rMax, rInner); end
    if rOuter < %inf then rMax = max(rMax, rOuter); end

    allValues = [rMax; abs(real(zeroLoc(:))); abs(imag(zeroLoc(:))); ..
                 abs(real(poleLoc(:))); abs(imag(poleLoc(:)))];
    plotLimit = max(allValues) + 0.6;

    a = gca();

    // Shade ROC region and draw dashed ROC boundaries.
    if rocType == "exterior" then
        a.background = color("light blue");
        xfpoly(rInner*cos(theta), rInner*sin(theta), color("white"));
        hMask = gce(); hMask.line_mode = "off";

        plot(rInner*cos(theta), rInner*sin(theta), "b--");
        hRoc = gce().children(1);

    elseif rocType == "interior" then
        a.background = color("white");
        xfpoly(rOuter*cos(theta), rOuter*sin(theta), color("light blue"));
        hFill = gce(); hFill.line_mode = "off";

        plot(rOuter*cos(theta), rOuter*sin(theta), "b--");
        hRoc = gce().children(1);

    else // "annulus"
        a.background = color("white");
        xfpoly(rOuter*cos(theta), rOuter*sin(theta), color("light blue"));
        hOuter = gce(); hOuter.line_mode = "off";

        xfpoly(rInner*cos(theta), rInner*sin(theta), color("white"));
        hInner = gce(); hInner.line_mode = "off";

        plot(rOuter*cos(theta), rOuter*sin(theta), "b--");
        hRoc = gce().children(1);
        plot(rInner*cos(theta), rInner*sin(theta), "b--");
    end

    // Draw unit circle, zeros, and poles (capture handles for legend).
    plot(cos(theta), sin(theta), "k--");
    hUnit = gce().children(1);

    plot(real(zeroLoc), imag(zeroLoc), "bo");
    hZero = gce().children(1);

    plot(real(poleLoc), imag(poleLoc), "rx");
    hPole = gce().children(1);

    // Configure axes.
    a.isoview = "on";
    a.tight_limits = "on";
    a.data_bounds = [-plotLimit, -plotLimit; plotLimit, plotLimit];
    a.x_location = "origin";
    a.y_location = "origin";
    a.grid_position = "foreground";

    xgrid();
    xtitle(figureTitle, "Real{z}", "Imaginary{z}");

    hLeg = legend([hRoc, hUnit, hZero, hPole], ["ROC", "|z|=1", "Zeros", "Poles"]);
    hLeg.font_size = 1;

endfunction

// ----------------------------------------------------------------
// Helper function: stem plot in Lab 4 style
// ----------------------------------------------------------------

function draw_stem(nVec, xVec, stemStyle, markerStyle, titleStr, yLabelStr)

    a = gca();
    a.auto_clear = "off";

    plot2d3(nVec, xVec, style=stemStyle);
    e = gce(); e.children.thickness = 2;
    plot(nVec, xVec, markerStyle);
    plot([min(nVec) - 0.5, max(nVec) + 0.5], [0, 0], "k-");

    a.auto_clear = "on";

    xgrid();
    xtitle(titleStr, "n", yLabelStr);

endfunction


// ================================================================
// COMPUTE ALL SIGNALS, ZEROS, AND POLES
// ================================================================

mprintf("\n========== EXERCISE 3: INVERSE Z-TRANSFORM ==========\n");

// --- PART A: X1(z) = 1 / (2 - 3z^-1 + z^-2) ---
n1 = -10:10;
uPos1 = bool2s(n1 >= 0);
uNeg1 = bool2s(n1 <= -1);

x1Case1 = (1 - 0.5 * (0.5 .^ n1)) .* uPos1;        // ROC1: |z| > 1
x1Case2 = -uNeg1 - 0.5 * (0.5 .^ n1) .* uPos1;     // ROC2: 0.5 < |z| < 1
x1Case3 = (-1 + 0.5 * (0.5 .^ n1)) .* uNeg1;       // ROC3: |z| < 0.5

zeros1 = [0; 0];
poles1 = [1; 0.5];
mprintf("X1(z): Poles at z = 0.5, 1.0 -> 3 possible ROCs.\n");

// --- PART B: X2(z) = (1 + 2z^-1 + z^-2) / (1 + 4z^-1 + 4z^-2) ---
n2 = -6:6;
uPos2 = bool2s(n2 >= 0);
uNeg2 = bool2s(n2 <= -1);
uNeg2Shift = bool2s(n2 <= -2);
d2 = bool2s(n2 == 0);

x2Case1 = 0.25 * d2 + ((n2 + 3) / 4) .* ((-2) .^ n2) .* uPos2;
x2Case2 = 0.25 * d2 - 0.5 * ((-2) .^ n2) .* uNeg2 + ..
          0.25 * (-n2 - 1) .* ((-2) .^ n2) .* uNeg2Shift;

zeros2 = [-1; -1];
poles2 = [-2; -2];
mprintf("X2(z): Double pole at z = -2 -> 2 possible ROCs.\n");

// --- PART C: X3(z) = (1 + z^-1) / ((1 - 0.5z^-1)^2 * (1 - 0.3z^-1)) ---
n3 = -6:8;
x3 = ((35 - 30 * n3) / 4) .* (0.5 .^ n3) .* bool2s(n3 <= -1) + ..
     (39 / 4) * (0.3 .^ n3) .* bool2s(n3 >= 0);

zeros3 = [0; 0; -1];
poles3 = [0.5; 0.5; 0.3];
mprintf("X3(z): Poles at z = 0.3, 0.5 (double); Given ROC: 0.3 < |z| < 0.5.\n");


// ================================================================
// DISPLAY EVERYTHING IN ONE WINDOW (3 x 4 GRID)
// ================================================================

scf(3);
clf();

f = gcf();
f.name = "Exercise 3 - Inverse Z-Transform Signals and ROCs";
f.figure_size = [1600, 950];

// --- Row 1: X1 Case 1 & X1 Case 2 ---
subplot(3, 4, 1);
draw_stem(n1, x1Case1, 2, "bo", "X1 - Case 1: Causal", "x1(n)");

subplot(3, 4, 2);
draw_pz_roc(zeros1, poles1, "exterior", 1.0, %inf, "X1 ROC: |z| > 1");

subplot(3, 4, 3);
draw_stem(n1, x1Case2, 5, "ro", "X1 - Case 2: Two-sided", "x1(n)");

subplot(3, 4, 4);
draw_pz_roc(zeros1, poles1, "annulus", 0.5, 1.0, "X1 ROC: 0.5 < |z| < 1");

// --- Row 2: X1 Case 3 & X2 Case 1 ---
subplot(3, 4, 5);
draw_stem(n1, x1Case3, 3, "go", "X1 - Case 3: Anticausal", "x1(n)");

subplot(3, 4, 6);
draw_pz_roc(zeros1, poles1, "interior", 0, 0.5, "X1 ROC: |z| < 0.5");

subplot(3, 4, 7);
draw_stem(n2, x2Case1, 2, "bo", "X2 - Case 1: Causal", "x2(n)");

subplot(3, 4, 8);
draw_pz_roc(zeros2, poles2, "exterior", 2.0, %inf, "X2 ROC: |z| > 2");

// --- Row 3: X2 Case 2 & X3 ---
subplot(3, 4, 9);
draw_stem(n2, x2Case2, 5, "ro", "X2 - Case 2: Anticausal", "x2(n)");

subplot(3, 4, 10);
draw_pz_roc(zeros2, poles2, "interior", 0, 2.0, "X2 ROC: |z| < 2");

subplot(3, 4, 11);
draw_stem(n3, x3, 2, "bo", "X3: Two-sided", "x3(n)");

subplot(3, 4, 12);
draw_pz_roc(zeros3, poles3, "annulus", 0.3, 0.5, "X3 ROC: 0.3 < |z| < 0.5");
