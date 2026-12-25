% @ElectroGeek255
% MATLAB Geek Bootcamp - Week 1
% ProblemSet 1
% Task 0 - Euler's number approximation
clear; clc;

n = input("Enter number of decimal digits: ");

e = 1;
fact = 1;
k = 1;

while true
    fact = fact * k;
    new_e = e + 1 / fact;

    if abs(new_e - e) < 0.5 * 10^(-n)
        e = new_e;
        break
    end

    e = new_e;
    k = k + 1;
end

fprintf("e = %.*f\n", n, e)