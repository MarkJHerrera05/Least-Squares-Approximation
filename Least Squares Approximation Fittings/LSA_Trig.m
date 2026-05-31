clc;
clear;

n = str2double(input('How many points would you like? ', 's'));
while isempty(n) || isnan(n) || n < 1 || mod(n,1) ~= 0 
    clc;
    n = str2double(input(['You must enter an integer greater than 1.\n' ...
        'Try Again.\nHow many points? '], 's'));
end

% Generate less scattered data
x = linspace(0, 10, n)';  % Generate x-coordinates
y_true = 3*sin(x) + 2*cos(x) - sin(2*x) + 4*cos(2*x) + 0.5*sin(3*x) - cos(3*x) + 2; % Deterministic function
% Noise
noise = randn(size(y_true)); % Make more random
y = y_true + noise; % Noisy y-values

% Design matrix
A = [sin(x), cos(x), sin(2*x), cos(2*x), sin(3*x), cos(3*x), ones(n,1)];

% Least squares solution
coeff = (A' * A) \ (A' * y);

% Extract coefficients
B = coeff(1);
C = coeff(2);
D = coeff(3);
E = coeff(4);
F = coeff(5);
G = coeff(6);
H = coeff(7);

% Fitted values
y_fit = A * coeff;
fprintf('y = %.4fsin(x) + %.4fcos(x) + %.4fsin(2x) + %.4fcos(2x) + %.4fsin(3x) + %.4fcos(3x) + %.4f\n', coeff)
% Plot
figure;
plot(x, y, 'b.', 'DisplayName', 'Data'); hold on;

plot(x, y_fit, 'k-', 'LineWidth', 2, 'DisplayName', 'Fitted Function');
xlabel('x');
ylabel('y');
legend;
title('Trigonometric Function Fitting Using Least Squares');
grid on;
