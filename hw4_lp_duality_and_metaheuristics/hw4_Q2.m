% HW4 Question 2
clear; clc;

% x1 = Apex->Cary, x2 = Apex->Durham, x3 = Boone->Cary, x4 = Boone->Durham
% x5, x6 = slack (unused cakes at Apex, Boone)

c = [1; 2; 3; 4; 0; 0];      % shipping costs

Aeq = [1 1 0 0 1 0;          % Apex supply = 70
    0 0 1 1 0 1;          % Boone supply = 80
    1 0 1 0 0 0;          % Cary demand = 50
    0 1 0 1 0 0];         % Durham demand = 60
beq = [70; 80; 50; 60];

lb = zeros(6,1);             % x >= 0
x0 = zeros(6,1);             % start at 0

[x, fval] = linprog(c, [], [], Aeq, beq, lb, []);

disp('Optimal x ='); disp(x)
disp('Minimum cost ='); disp(fval)
