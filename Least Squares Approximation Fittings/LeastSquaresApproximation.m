%{
Least Squares Aproximation
Mark Herrera
November 28, 2024
MA 432 - Linear Algebra 


This function solves the system Ax = b, using (A^T)A(x^*) = (A^T)b

%}


clc
clear all

%Inputs
m = str2double(input('How many rows (m in mxn)? ', 's'));
while isempty(m) || isnan(m) || m < 1 || mod(m,1) ~= 0 
    clc
    n = str2double(input(['You must enter an integer greater ' ...
        'than 1.\nTry Again.\nHow many rows? '], 's'));
end
n = str2double(input('How many columns (n in mxn)? ', 's'));
while isempty(n) || isnan(n) || n < 1 || mod(n,1) ~= 0 
    clc
    n = str2double(input(['You must enter an integer greater ' ...
        'than 1.\nTry Again.\nHow many columns? '], 's'));
end

A = round(rand(m,n)*10);
b = round(rand(m,1)*10);


% Solve using least squares
x_LSA = (A' * A) \ (A' * b);

% Display the results
if m < 5 || n < 5
    disp('Matrix A')
    disp(A)
    disp('Vector b')
    disp(b)
    disp('Least Squares Approximation (x):');
    disp(x_LSA);
end

% Residual error
residual = norm(A * x_LSA - b);
disp('Residual Error (R = ||Ax - b||):');
disp(residual);

