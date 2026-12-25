% @ElectroGeek255
% MATLAB Geek Bootcamp - Week 4
% ProblemSet 4
% Task 0 - RC Circuit Symbolic Solution
clc; clear; close all;

% Symbolic variables
syms Vc(t) R C Vs

% Given values
R_val = 1000;      % ohm
C_val = 1e-6;      % farad
Vs_val = 5;        % volt

% ODE and initial condition
ode = R*C*diff(Vc, t) + Vc == Vs;
cond = Vc(0) == 0;

% Symbolic solution
Vc_sol = dsolve(ode, cond);

% Display symbolic solution
disp('Symbolic solution:');
disp(Vc_sol)
pretty(Vc_sol)

% Substitute numerical values
Vc_num = subs(Vc_sol, [R, C, Vs], [R_val, C_val, Vs_val]);

disp('Numerical solution:');
disp(Vc_num);

% Plot with fplot
fplot(Vc_num, [0, 10*R_val*C_val], 'LineWidth', 3);
ylim([0 6])
xlabel('Time t (s)');
ylabel('Capacitor voltage V_c (V)');
title('RC Circuit Capacitor Charging');
grid on;