%{
Least Squares Aproximation
Mark Herrera
December 2, 2024
MA 432 - Linear Algebra 


This function solves the system Ax^ = b, using (A^T)A(x^*) = (A^T)b

%}


clc
clear all

%Inputs

n = str2double(input('How many points to aproximate? ', 's'));
while isempty(n) || isnan(n) || n < 1 || mod(n,1) ~= 0 
    clc
    n = str2double(input(['You must enter an integer greater ' ...
        'than 1.\nTry Again.\nHow many columns? '], 's'));
end


% Given points
x = rand(1,n)*10; % x-coordinates
y = rand(1,n)*10; % y-coordinates

% Number of points
n = length(x);

% LINE OF BEST FIT (y = mx + c)
% Construct the design matrix for a line: [x, 1]
A_line = [x(:), ones(n, 1)];
% Solve for [m; c] using least squares
coeff_line = A_line \ y(:);
m = coeff_line(1); % slope
c = coeff_line(2); % intercept

% PARABOLA OF BEST FIT (y = ax^2 + bx + c)
% Construct the design matrix for a parabola: [x^2, x, 1]
A_parabola = [x(:).^2, x(:), ones(n, 1)];
% Solve for [a; b; c] using least squares
coeff_parabola = A_parabola \ y(:);
a = coeff_parabola(1); % coefficient of x^2
b = coeff_parabola(2); % coefficient of x
c_parabola = coeff_parabola(3); % constant term

% Display results
disp('Line of Best Fit:');
fprintf('y = %.4fx + %.4f\n', m, c);

disp('Parabola of Best Fit:');
fprintf('y = %.4fx^2 + %.4fx + %.4f\n', a, b, c_parabola);

% Plot the results
x_fit = linspace(min(x), max(x), 100); % Fine x values for smooth curve
y_line_fit = m * x_fit + c; % Line of best fit
y_parabola_fit = a * x_fit.^2 + b * x_fit + c_parabola; % Parabola of best fit

figure;
hold on;
scatter(x, y, 'ro', 'filled', 'DisplayName', 'Data Points'); % Original points
plot(x_fit, y_line_fit, 'b-', 'LineWidth', 2, 'DisplayName', 'Line of Best Fit');
plot(x_fit, y_parabola_fit, 'g--', 'LineWidth', 2, 'DisplayName', 'Parabola of Best Fit');
legend;
xlabel('x');
ylabel('y');
title('Least Squares Fit: Line and Parabola');
grid on;
hold off;
