% @ElectroGeek255
% MATLAB Geek Bootcamp - Week 4
% ProblemSet 4
% Task 0 - Simpson's Rule
clc; clear; close all;

% Input n
n = input('Enter number of subintervals (must be even): ');

if mod(n, 2) ~= 0
    error('n must be even!');
end

% Interval
a = 0;
b = 1;

% Integrand
f = @(x) exp(-x.^2);

% Step size and sample points
h = (b - a) / n;
x = a:h:b;
y = f(x);

% Simpson coefficients
coeff = ones(1, n+1);
coeff(2:2:end-1) = 4;
coeff(3:2:end-2) = 2;

% Simpson formula
I = (h/3) * sum(coeff .* y);

fprintf('Approximate integral: %.10f\n', I);