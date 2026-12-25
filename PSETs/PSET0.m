% @ElectroGeek255
% MATLAB Geek Bootcamp - Week 0
% ProblemSet 0
% Fruit Shop Mystery
clear; clc;

A = [
    1   1.5   4   5   1.5   1
    1   2     3   3   3     0.5
    1   2     1   3   1.5   1
    3   1     2   1   3     0.5
    0.5 2     2   6   2     1
    0   0.5   1   0   0.5   18
];

total = [
    39.35
    41.71
    31.59
    37.28
    42.60
    65.69
];

prices = A \ total;

names = ["Carrot", "Cucumber", "Banana", ...
         "Eggplant", "Cherry", "Peach"];

for i = 1:length(prices)
    fprintf("%s: $%.2f per kg\n", names(i), prices(i));
end