% ECE 572 - Homework 3, Problem 4: BFGS Algorithm
clear; clc; close all;

% Setup Contour Plot
[X1, X2] = meshgrid(-1:0.02:1, -1:0.02:1);
Z = (X2 - X1).^4 + 12.*X1.*X2 - X1 + X2 - 3;
figure(3); hold on; box on;
contour(X1, X2, Z, 35, 'LineWidth', 0.8);
colormap(jet); colorbar;
xlabel('x_1'); ylabel('x_2');
title('Problem 4: BFGS Optimization Trajectories');
axis([-1 1 -1 1]);

% Objective function and Gradient
f = @(x) (x(2) - x(1))^4 + 12*x(1)*x(2) - x(1) + x(2) - 3;
grad = @(x) [ 4*(x(1) - x(2))^3 + 12*x(2) - 1; 
    -4*(x(1) - x(2))^3 + 12*x(1) + 1];

starts = {[0.55; 0.7], [-0.9; -0.5]};
colors = {'r', 'b'};
markers = {'ro', 'bs'};

for s = 1:2
    x = starts{s};
    H = eye(2);
    path = x;
    fprintf('\n=== START %d: x^(0) = [%.2f; %.2f] ===\n', s, x(1), x(2));

    for k = 1:15
        g = grad(x);
        if norm(g) < 1e-4, break; end

        d = -H * g;
        a_opt = fminbnd(@(a) f(x + a*d), 0, 1);
        x_next = x + a_opt * d;
        path = [path, x_next];

        delta_x = x_next - x;
        delta_g = grad(x_next) - g;

        % BFGS Update
        dx_dg = delta_g' * delta_x;
        Hg = H * delta_g;
        dg_Hg = delta_g' * Hg;
        if abs(dx_dg) > 1e-8
            term1 = (1 + dg_Hg / dx_dg) * (delta_x * delta_x') / dx_dg;
            term2 = (Hg * delta_x' + delta_x * Hg') / dx_dg;
            H = H + term1 - term2;
        end

        fprintf('Iter %2d: x = [%.4f, %.4f], f(x) = %.4f, alpha = %.4f\n', ...
            k, x_next(1), x_next(2), f(x_next), a_opt);
        x = x_next;
    end

    % Plot trajectory points and arrows
    plot(path(1,:), path(2,:), markers{s}, 'MarkerFaceColor', colors{s}, 'MarkerSize', 5);
    for k = 1:size(path, 2)-1
        quiver(path(1,k), path(2,k), path(1,k+1)-path(1,k), path(2,k+1)-path(2,k), ...
            0, 'Color', colors{s}, 'LineWidth', 1.5, 'MaxHeadSize', 0.5);
    end
end

legend({'Contours', 'Start 1 Path', '', 'Start 2 Path'}, 'Location', 'best');
grid on; hold off;