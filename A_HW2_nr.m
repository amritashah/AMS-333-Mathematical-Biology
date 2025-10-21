function HW2_nr

medium = 1; % liters of liquid medium
K = 1E9 * medium*1000; % determine K, carrying capacity
R0 = 3 * log(2);

%initialize data vectors
iterations = [];
error_values = [];
guesses = [];

tol = 1e-4; % tolerance threshold
x = 0.9*K; % initial guess
i = 0; % initialize counter
iterations(i+1) = i;
error_values(i+1) = f(x);
guesses(i+1) = x;
disp([ i x f(x) ])


while abs(f(x)) > tol
       x = x - f(x)/df(x);
       i = i + 1
       iterations(i+1) = i;
       error_values(i+1) = f(x);
       guesses(i+1) = x;
       disp([ i x f(x) ])
end
% return data vectors
iterations
error_values
guesses


function y = f(x)
    medium = 1; % liters of liquid medium
    K = 1E9 * medium*1000; % calculate K, carrying capacity
    Ro = 3 * log(2); % calculate Ro
	y = Ro * x * (1 - x/K);

function y = df(x)
    medium = 1; % liters of liquid medium
    K = 1E9 * medium*1000; % determine K, carrying capacity
    R0 = 3 * log(2); % calculate Ro
    y = -(R0 * (2*x -K)) / K;
    
