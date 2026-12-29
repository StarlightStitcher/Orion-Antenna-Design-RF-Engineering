%%%%%%%%%%%%%%%
%%% Regina Velazquez EGRE 541 HW 5 %%%%%%%
close all; clearvars; clc

fr = 5.8e9;
Er = 4.4;

C = physconst('LightSpeed');

h = 1.5e-3;

W = C / (2*fr) * sqrt(2 / (Er + 1));

Ereff = ((Er + 1) / 2) + ((Er - 1) / 2) * (1 + 12 * (h / W))^(-1/2);

deltaL = h * (0.412) * ((Ereff + 0.3)*((W/h)+0.264)) / ...
    ((Ereff - 0.258)*((W/h) + 0.8));

L = C / (2 * fr * sqrt(Ereff));

Leff = L - 2 * deltaL;


%% Probe Fed Stuff
syms x0
Zin = 90 * (Er^2 / (Er - 1)) * (L / W)^2;
Zin_50 = Zin * (cos(sym(pi) / L * x0))^2;

% figure(Name='X0', NumberTitle='off');
% fplot(x0,Zin_50);

x0 = (L / sym(pi)) * acos(sqrt((50) / Zin));
y0 = W/2;

%% Print Stuff
fprintf("-------- Done ---------\n");
fprintf("Width (W): %f\n", W);
fprintf("Length (L): %f\n", L);
fprintf("Length Extension (deltaL): %f\n", deltaL);
fprintf("Length effective (Leff): %f\n", Leff);
fprintf("Er effective (Ereff): %f\n", Ereff);
fprintf("Zin: %f\n", Zin);
fprintf("Probe Pos: (%f, %f)\n", x0, y0);

fprintf("\n-------- In mm now --------\n");
fprintf("Width (W): %f\n", W * 1000.0);
fprintf("Length (L): %f\n", L * 1000.0);
fprintf("Length Extension (deltaL): %f\n", deltaL * 1000.0);
fprintf("Length Effective (Leff): %f\n", Leff * 1000.0);
fprintf("Probe Pos: (%f, %f)\n", x0 * 1000.0, y0 * 1000.0);

%%
syms L W Zin(L, W) x0(L, W)
Zin(L, W) = 90 * (Er^2 / (Er - 1)) * (L / W)^2;
x0(L, W) = (L / sym(pi)) * acos(sqrt((50) / Zin(L,W)));
