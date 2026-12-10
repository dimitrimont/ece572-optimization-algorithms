% HW4 Question 4
clear; clc; close all;
rng(1);                              % same random numbers every run

f = @(x1, x2) (x2 - x1).^4 + 12*x1.*x2 - x1 + x2 - 3;

d    = 20;      % number of particles
N    = 50;      % number of generations
c1   = 2;       % cognitive coefficient
c2   = 2;       % social coefficient
vmax = 0.2;     % speed limit

% random positions and velocities in [-1,1]
x = 2*rand(d,2) - 1;
v = vmax*(2*rand(d,2) - 1);
p = x;                               % personal bests
fp = f(p(:,1), p(:,2));
[fg, i] = min(fp);
g = p(i,:);                          % global best

best = zeros(N,1); avg = zeros(N,1); worst = zeros(N,1);

for k = 1:N
    w = 0.9 - 0.5*(k-1)/(N-1);       % inertia: 0.9 down to 0.4

    % update velocity and position
    r = rand(d,2);
    s = rand(d,2);
    v = w*v + c1*r.*(p - x) + c2*s.*(g - x);
    v = min(max(v, -vmax), vmax);    % limit speed
    x = min(max(x + v, -1), 1);      % stay inside [-1,1]
    fx = f(x(:,1), x(:,2));

    % update personal bests
    better = fx < fp;
    p(better,:) = x(better,:);
    fp(better) = fx(better);

    % update global best
    [fmin, i] = min(fp);
    if fmin < fg
        fg = fmin;
        g = p(i,:);
    end

    best(k) = min(fx); avg(k) = mean(fx); worst(k) = max(fx);
end

fprintf('PSO: x* = [%.4f, %.4f], f(x*) = %.4f\n', g(1), g(2), fg);

figure;
plot(1:N, best, 'b-', 1:N, avg, 'k--', 1:N, worst, 'r:', 'LineWidth', 1.5);
xlabel('Generation'); ylabel('f(x)'); title('PSO');
legend('Best', 'Average', 'Worst'); grid on;
