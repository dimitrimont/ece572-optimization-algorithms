% setup contour plot
[x1, x2] = meshgrid(-1:0.05:1, -1:0.05:1);
Z = (x1 - x2).^4 + 12.*x1.*x2 - x1 + x2 - 3;
figure(4); hold on;
contour(x1, x2, Z, 30);
xlabel('x_1'); ylabel('x_2');
title('Problem 4: Newton''s Method Trajectories');

% define gradient and Hessian 
g = @(x) [4*(x(1) - x(2))^3 + 12*x(2) - 1; 
    -4*(x(1) - x(2))^3 + 12*x(1) + 1];

F = @(x) [12*(x(1) - x(2))^2,          -12*(x(1) - x(2))^2 + 12;
    -12*(x(1) - x(2))^2 + 12,      12*(x(1) - x(2))^2];

iters = 10; 
start1 = [0.55; 0.7];
start2 = [-0.9; -0.5];

% run newton method for start 1
x = start1; path_nw1 = x;
for i = 1:iters
    x = x - F(x) \ g(x); 
    path_nw1 = [path_nw1, x];
end

% run newton method for start 2
x = start2; path_nw2 = x;
for i = 1:iters
    x = x - F(x) \ g(x);
    path_nw2 = [path_nw2, x];
end

% plot paths
plot(path_nw1(1,:), path_nw1(2,:), 'g-d', 'LineWidth', 1.5, 'MarkerSize', 5, 'MarkerFaceColor', 'g');
plot(path_nw2(1,:), path_nw2(2,:), 'g-d', 'LineWidth', 1.5, 'MarkerSize', 5, 'MarkerFaceColor', 'g');

legend('Contours', 'Newton (Start 1)', 'Newton (Start 2)', 'Location', 'best');
hold off;

% print final values
fprintf('\n NEWTON''S METHOD FINAL VALUES\n');
fprintf('Start 1 converged to: x1 = %.4f, x2 = %.4f\n', path_nw1(1,end), path_nw1(2,end));
fprintf('Start 2 converged to: x1 = %.4f, x2 = %.4f\n', path_nw2(1,end), path_nw2(2,end));