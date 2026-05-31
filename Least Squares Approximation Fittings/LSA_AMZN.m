%{
Least Squares Aproximation
Mark Herrera
December 2, 2024
MA 432 - Linear Algebra 


This function solves the system Ax^ = b, using (A^T)A(x^*) = (A^T)b

%}
clc;
clear;

% Data from the AMZn
dates = {'29-Nov-24', '27-Nov-24', '26-Nov-24', '25-Nov-24', '22-Nov-24', '21-Nov-24', ...
         '20-Nov-24', '19-Nov-24', '18-Nov-24', '15-Nov-24', '14-Nov-24', '13-Nov-24', ...
         '12-Nov-24', '11-Nov-24', '8-Nov-24', '7-Nov-24', '6-Nov-24', '5-Nov-24', ...
         '4-Nov-24', '1-Nov-24'};

dates_num = [29, 27, 26, 25, 22, 21, 20, 19, 18, 15, 14, 13, 12, 11, 8, 7, 6, 5, 4, 1]';

openPrices = [205.83, 206.98, 201.9, 199.28, 198.25, 203.49, 202.98, 199.33, ...
              204.15, 206.76, 214.16, 209.4, 208.37, 208.5, 209.72, 207.44, ...
              200.01, 196.04, 196.45, 199];

highPrices = [208.2, 207.64, 208, 201.95, 199.26, 203.49, 203.13, 205.3, ...
              204.67, 207.34, 215.9, 215.09, 209.54, 209.65, 209.96, 212.25, ...
              207.55, 199.82, 197.33, 200.5];

lowPrices = [204.59, 205.05, 201.79, 199, 196.75, 195.75, 199.45, 198.78, ...
             200.95, 199.61, 210.88, 209.14, 206.01, 205.59, 207.44, 207.19, ...
             199.14, 195.99, 194.31, 197.02];

closePrices = [207.89, 205.74, 207.86, 201.45, 197.12, 198.38, 202.88, 204.61, ...
               201.7, 202.61, 211.48, 214.1, 208.91, 206.84, 208.18, 210.05, ...
               207.09, 199.5, 195.78, 197.93];

% Convert dates to MATLAB serial date numbers for plotting
dateNums = datenum(dates, 'dd-mmm-yy');

%Least Squares Approximation: High Prices
A = [dates_num.^4, dates_num.^3, dates_num.^2, dates_num, ones(20,1)];
coeff_high = (A'* A)\(A' * highPrices');
B_high = coeff_high(1);
C_high = coeff_high(2);
D_high = coeff_high(3);
E_high = coeff_high(4);
F_high = coeff_high(5);


%Least Squares Approximation: High Prices
coeff_low = (A'* A)\(A' * lowPrices');
B_low = coeff_low(1);
C_low = coeff_low(2);
D_low = coeff_low(3);
E_low = coeff_low(4);
F_low = coeff_low(5);

y_LSA_high = A * coeff_high;
fprintf('f(LSA High) = %.2fx^4 + %.2fx^3 + %.2fx^2 + %.2fx + %.2f\n', coeff_high)
y_LSA_low = A * coeff_low;
fprintf('\nf(LSA Low) = %.2fx^4 + %.2fx^3 + %.2fx^2 + %.2fx + %.2f\n\n', coeff_low)

residual_high = norm(y_LSA_high - highPrices');
disp('Residual Error for High Prices (R = ||Ax^ - b||):');
disp(residual_high);
residual_low = norm(y_LSA_low - lowPrices');
disp('Residual Error for Low Prices (R = ||Ax^ - b||):');
disp(residual_low);

future = input('\nWhat date would you like to predict?\n');
find_high = (B_high * future^4) + (C_high * future^3) + (D_high * future^2) + (E_high * future) + F_high;
find_low = (B_low * future^4) + (C_low * future^3) + (D_low * future^2) + (E_low * future) + F_low;
fprintf('In November %d, the high was %0.2f and the low was %0.2f\n', future, find_high, find_low)

% Plotting the Open, High, Low, and Close prices along with the best fit lines
figure;

hold on;
%plot(dateNums, openPrices, '.', 'DisplayName', 'Open', 'MarkerSize', 6, 'LineWidth', 1.5);
plot(dateNums, highPrices, 'go', 'DisplayName', 'High', 'MarkerSize', 6, 'LineWidth', 1.5);
plot(dateNums, lowPrices, 'ro', 'DisplayName', 'Low', 'MarkerSize', 6, 'LineWidth', 1.5);
%plot(dateNums, closePrices, '.', 'DisplayName', 'Close', 'MarkerSize', 6, 'LineWidth', 1.5);

% Plot the least squares fit lines
plot(dateNums, y_LSA_high, 'g--', 'DisplayName', 'High Fit Line', 'LineWidth', 1.5);
plot(dateNums, y_LSA_low, 'r--', 'DisplayName', 'Low Fit Line', 'LineWidth', 1.5);

% Formatting the plot
datetick('x', 'dd-mmm-yy', 'keeplimits');
xlabel('Date');
ylabel('Price (USD)');
title('AMZN Stock Prices with Least Squares Fit (High & Low Prices)');
legend('show');
grid on;

hold off;
