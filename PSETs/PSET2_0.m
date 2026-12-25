% @ElectroGeek255
% MATLAB Geek Bootcamp - Week 2
% ProblemSet 2
% Task 0 - Most Popular Technologies

technologies = ["JavaScript" "HTML/CSS" "SQL" "Python" "Bash/Shell" ...
                "Java" "C#" "C++" "PHP" "C"];

popularity = [66.0 61.9 58.6 57.9 48.7 ...
              29.4 27.8 23.5 23.4 22.0];

bar(popularity)

xticklabels(technologies)
xlabel("Technology")
ylabel("Popularity (%)")
title("Most Popular Technologies - Stack Overflow 2025")
grid on