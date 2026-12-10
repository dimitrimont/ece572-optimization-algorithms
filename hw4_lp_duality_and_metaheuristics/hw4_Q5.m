% HW4 Question 5
clear; clc;

% Primal in standard form, x = [I1 I2 I3 I4 I5 s1 s2 s3 s4 s5]
% max 10I2 + 6I4 + 20I5  ->  min -10I2 - 6I4 - 20I5
c = [0; -10; 0; -6; -20; 0; 0; 0; 0; 0];

A = [1 -1 -1  0  0  0 0 0 0 0;      % I1 = I2 + I3
    0  0  1 -1 -1  0 0 0 0 0;      % I3 = I4 + I5
    eye(5) eye(5)];                % I + slack = current limit
b = [0; 0; 4; 3; 3; 2; 2];

% Dual: max b'*lambda  s.t.  A'*lambda <= c  (lambda free)
% linprog minimizes, so use -b
[lambda, fval] = linprog(-b, A', c);

disp('Optimal lambda ='); disp(lambda)
disp('Dual optimal value ='); disp(-fval)
