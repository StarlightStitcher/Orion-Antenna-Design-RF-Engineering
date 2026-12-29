%%%%%%%%%%%%%%%
%%% Regina Velazquez - EGRE 541 HW 5
close all; clearvars; clc

fr = 5.8e9;
Er = 4.4;
C = physconst('LightSpeed');
h = 1.5e-3;

W = C / (2*fr) * sqrt(2 / (Er + 1));
Ereff = ((Er + 1) / 2) + ((Er - 1) / 2) * (1 + 12 * (h / W))^(-1/2);
deltaL = h * 0.412 * ((Ereff + 0.3)*((W/h)+0.264)) / ...
    ((Ereff - 0.258)*((W/h) + 0.8));

L = C / (2 * fr * sqrt(Ereff));
Leff = L - 2 * deltaL;

%% Probe-fed input impedance and feed position
syms x0
Zin = 90 * (Er^2 / (Er - 1)) * (L / W)^2;
Zin_50 = Zin * (cos(sym(pi) / L * x0))^2; %#ok<NASGU>
x0 = (L / sym(pi)) * acos(sqrt(50 / Zin));
y0 = W/2;

%% Report calculated dimensions
fprintf("-------- Design calculations --------\n");
fprintf("Width (W): %.6f mm\n", W * 1000);
fprintf("Length (L): %.6f mm\n", L * 1000);
fprintf("Length extension (deltaL): %.6f mm\n", deltaL * 1000);
fprintf("Effective length (Leff): %.6f mm\n", Leff * 1000);
fprintf("Effective permittivity (Ereff): %.6f\n", Ereff);
fprintf("Estimated input impedance (Zin): %.6f ohms\n", Zin);
fprintf("Probe position: (%.6f, %.6f) mm\n", double(x0 * 1000), y0 * 1000);
