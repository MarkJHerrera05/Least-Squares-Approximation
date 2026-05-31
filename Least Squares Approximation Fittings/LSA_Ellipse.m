clc;
clear;

n = str2double(input('How many points would you like? ', 's'));
while isempty(n) || isnan(n) || n < 1 || mod(n,1) ~= 0 
    clc;
    n = str2double(input(['You must enter an integer greater than 1.\n' ...
        'Try Again.\nHow many points? '], 's'));
end

% Generate ellipse data
theta = linspace(0, 10, n); % Parameter for generating points on the ellipse
a = 5; % Semi-major axis
b = 3; % Semi-minor axis
xc = 2; % x-center
yc = -1; % y-center
x = xc + a * cos(theta); % x-coordinates of the ellipse
y = yc + b * sin(theta); % y-coordinates of the ellipse

% Add small noise to the data
x = x + .1 * linspace(0, 10, n)
y = y + 0.1 * rand(1,n)
y = y';
x = x';
% Design matrix
A = [x.^2, x.*y, y.^2, x, y, ones(n,1)]

% Solve the least squares problem
coeff = (A' * A) \ (A' * y)

% Extract coefficients
B = coeff(1);
C = coeff(2);
D = coeff(3);
E = coeff(4);
F = coeff(5);
G = coeff(6);

% Define the fitted ellipse equation
syms x_sym y_sym
ellipse_eq = B*x_sym^2 + C*x_sym*y_sym + D*y_sym^2 + E*x_sym + F*y_sym + G;

% Plot the original data points
figure;
scatter(x, y, 20, 'bo', 'filled', 'DisplayName', 'Noisy Data'); hold on;

% Plot the fitted ellipse
fimplicit(ellipse_eq, [min(x)-1, max(x)+1, min(y)-1, max(y)+1], ...
          'r-', 'LineWidth', 2, 'DisplayName', 'Fitted Ellipse');

% Add labels, legend, and title
xlabel('x');
ylabel('y');
legend('Location', 'best');
title('Ellipse Fitting Using Least Squares');
grid on;
axis equal; % Ensure equal scaling for x and y axes