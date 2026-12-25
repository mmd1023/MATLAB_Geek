% @ElectroGeek255
% MATLAB Geek Bootcamp - Week 3
% ProblemSet 3
% Task 0 - Bitcoin Price - Last Year
clear; clc;

data = readtable("BTC_USD.csv");

date  = data.Date;
price = data.Close;

plot(date, price, "LineWidth", 2)

xlabel("Date")
ylabel("Bitcoin Price (USD)")
title("Bitcoin Price - Last Year")
grid on

avgPrice = mean(price);
maxPrice = max(price);
minPrice = min(price);

hold on;
yline(avgPrice, 'y--') % yline(val): Horizontal line with constant y-value
yline(maxPrice, 'g--')
yline(minPrice, 'r--')
legend(["Price", "Avg", "Max", "Min"])

fprintf("Average price: $%.2f\n", avgPrice)
fprintf("Maximum price: $%.2f\n", maxPrice)
fprintf("Minimum price: $%.2f\n", minPrice)