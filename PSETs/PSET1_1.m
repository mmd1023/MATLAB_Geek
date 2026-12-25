% @ElectroGeek255
% MATLAB Geek Bootcamp - Week 1
% ProblemSet 1
% Task 1 - Greedily cookie eating
clear; clc;

start  = input("Start Times: "); % [1 2 4 6 5]
finish = input("End Times: "); % [3 5 6 7 9]

[finish, idx] = sort(finish);
start = start(idx);

cookies = 0;
lastFinish = 0;

for i = 1:length(start)
    if start(i) >= lastFinish
        cookies = cookies + 1;
        lastFinish = finish(i);
    end
end

fprintf("Maximum cookies = %d\n", cookies)