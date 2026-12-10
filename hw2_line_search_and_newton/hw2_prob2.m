% define range for x1 and x2 [-1, 1] with step size of 0.05
[x1, x2] = meshgrid(-1:0.05:1, -1:0.05:1);

% define function
f = (x1 - x2).^4 + 12.*x1.*x2 - x1 + x2 - 3;

% (a): 3D Plot
figure(1);
mesh(x1, x2, f);
box on; 
xlabel('x_1'); ylabel('x_2'); zlabel('f');
title('Problem 2(a): 3D Mesh Plot');

% (b): Contour Plot
figure(2);
contour(x1, x2, f, 20); 
xlabel('x_1'); ylabel('x_2');
title('Problem 2(b): Contour Plot with 20 Contours');