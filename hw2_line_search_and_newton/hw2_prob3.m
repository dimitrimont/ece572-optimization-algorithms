% Problem 3: Gradient Descent and Steepest Descent

% 1. Setup the Contour Plot Background
[x1, x2] = meshgrid(-1:0.05:1, -1:0.05:1);
Z = (x1 - x2).^4 + 12.*x1.*x2 - x1 + x2 - 3;
figure(3); hold on;
contour(x1, x2, Z, 30);
xlabel('x_1'); ylabel('x_2');
title('Problem 3: Optimization Trajectories');

% Define the function and gradient as anonymous functions
f = @(x) (x(1) - x(2))^4 + 12*x(1)*x(2) - x(1) + x(2) - 3;
grad = @(x) [4*(x(1) - x(2))^3 + 12*x(2) - 1; 
            -4*(x(1) - x(2))^3 + 12*x(1) + 1];

% --- Fixed Gradient Descent (alpha = 0.02) ---
alpha = 0.02;
iters = 50;
start1 = [0.55; 0.7];
start2 = [-0.9; -0.5];

% Run GD for Start 1
x = start1; path_gd1 = x;
for i = 1:iters
    x = x - alpha * grad(x);
    path_gd1 = [path_gd1, x];
end

% Run GD for Start 2
x = start2; path_gd2 = x;
for i = 1:iters
    x = x - alpha * grad(x);
    path_gd2 = [path_gd2, x];
end

% Plot GD paths (Red lines with circle markers)
plot(path_gd1(1,:), path_gd1(2,:), 'r-o', 'LineWidth', 1.5, 'MarkerSize', 4);
plot(path_gd2(1,:), path_gd2(2,:), 'r-o', 'LineWidth', 1.5, 'MarkerSize', 4);

% --- Steepest Descent (Exact Line Search) ---
% Run SD for Start 1
x = start1; path_sd1 = x;
for i = 1:iters
    d = -grad(x);
    % Find optimal alpha using fminbnd (1D optimization)
    a_opt = fminbnd(@(a) f(x + a*d), 0, 1);
    x = x + a_opt * d;
    path_sd1 = [path_sd1, x];
end

% Run SD for Start 2
x = start2; path_sd2 = x;
for i = 1:iters
    d = -grad(x);
    a_opt = fminbnd(@(a) f(x + a*d), 0, 1);
    x = x + a_opt * d;
    path_sd2 = [path_sd2, x];
end

% Plot SD paths (Blue lines with square markers)
plot(path_sd1(1,:), path_sd1(2,:), 'b-s', 'LineWidth', 1.5, 'MarkerSize', 4);
plot(path_sd2(1,:), path_sd2(2,:), 'b-s', 'LineWidth', 1.5, 'MarkerSize', 4);

legend('Contours', 'GD (Start 1)', 'GD (Start 2)', 'SD (Start 1)', 'SD (Start 2)', 'Location', 'best');
hold off;

% Print Final Values to the Command Window
fprintf('--- FINAL MINIMUM VALUES FOUND ---\n');
fprintf('Gradient Descent (Start 1) converged to: x1 = %.4f, x2 = %.4f\n', path_gd1(1,end), path_gd1(2,end));
fprintf('Steepest Descent (Start 1) converged to: x1 = %.4f, x2 = %.4f\n', path_sd1(1,end), path_sd1(2,end));
fprintf('Gradient Descent (Start 2) converged to: x1 = %.4f, x2 = %.4f\n', path_gd2(1,end), path_gd2(2,end));
fprintf('Steepest Descent (Start 2) converged to: x1 = %.4f, x2 = %.4f\n', path_sd2(1,end), path_sd2(2,end));
