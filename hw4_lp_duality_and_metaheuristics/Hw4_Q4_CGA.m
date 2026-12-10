% HW4 Question 4 (CGA)
clear; clc; close all;
rng(1);                              % same random numbers every run

f = @(x1, x2) (x2 - x1).^4 + 12*x1.*x2 - x1 + x2 - 3;

pop_n = 50;      % population size
N     = 100;     % number of generations
bit_n = 16;      % bits per variable
pc    = 0.75;    % crossover probability
pm    = 0.01;    % mutation probability
L     = 2*bit_n; % chromosome length

pop = rand(pop_n, L) > 0.5;          % random binary chromosomes

best = zeros(N,1); avg = zeros(N,1); worst = zeros(N,1);

for k = 1:N
    % Decode and evaluate
    [x1, x2] = decode(pop, bit_n);
    fx = f(x1, x2);
    [best(k), ib] = min(fx);
    avg(k) = mean(fx);
    worst(k) = max(fx);
    xbest = [x1(ib), x2(ib)];

    % Fitness for minimizing: lower f = higher fitness
    fit = max(fx) - fx;
    if sum(fit) == 0
        fit = ones(pop_n,1);
    end
    cum = cumsum(fit)/sum(fit);
    cum(end) = 1;

    % keep the best 2
    [~, idx] = sort(fx);
    new_pop = pop;
    new_pop(1:2,:) = pop(idx(1:2),:);

    % Roulette selection + one-point crossover
    for i = 2:pop_n/2
        p1 = pop(find(cum > rand, 1), :);
        p2 = pop(find(cum > rand, 1), :);
        if rand < pc
            cp = randi(L-1);                     % crossover point
            new_pop(2*i-1,:) = [p1(1:cp) p2(cp+1:end)];
            new_pop(2*i,:)   = [p2(1:cp) p1(cp+1:end)];
        else
            new_pop(2*i-1,:) = p1;
            new_pop(2*i,:)   = p2;
        end
    end

    % Mutation: flip bits (not the 2 elites)
    mask = rand(pop_n, L) < pm;
    mask(1:2,:) = false;
    pop = xor(new_pop, mask);
end

fprintf('CGA: x* = [%.4f, %.4f], f(x*) = %.4f\n', xbest(1), xbest(2), best(N));

figure;
plot(1:N, best, 'b-', 1:N, avg, 'k--', 1:N, worst, 'r:', 'LineWidth', 1.5);
xlabel('Generation'); ylabel('f(x)'); title('CGA');
legend('Best', 'Average', 'Worst'); grid on;

% Binary string -> number in [-1, 1]
function [x1, x2] = decode(pop, bit_n)
w = 2.^(bit_n-1:-1:0)';                      % bit place values
int1 = double(pop(:, 1:bit_n)) * w;
int2 = double(pop(:, bit_n+1:end)) * w;
x1 = -1 + 2*int1/(2^bit_n - 1);
x2 = -1 + 2*int2/(2^bit_n - 1);
end
