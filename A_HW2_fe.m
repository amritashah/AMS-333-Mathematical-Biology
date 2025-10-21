function HW2_fe

deltaTau = 1; % `1 hour time step
maxT = 24; % maximum time
X_initial = 100; % initial bacterial population

t = 0:deltaTau:maxT;
X = zeros(size(t));
numIterations = maxT/deltaTau; % = 24

X(1) = X_initial; %set x(0)
%% Use "for" loop to implement the iterations
for i = 1:numIterations
    X(i+1) = X(i) + f(X(i)) * deltaTau;
end    

X(end)

plot(t,X, 'b')
xlabel('Time (hours)')
ylabel('E. coli population')
title('E. coli growth modeled exponentially and logistically')
legend({'Simple Exponential Growth Model', 'Logistic Growth Model', 'Forward Euler Model'})

function dx_dt=f(x)
    medium = 1; % liters of liquid medium
    K = 1E9 * medium*1000; % determine K, carrying capacity
    R0 = 3 * log(2);
    dx_dt = R0 * x * (1 - (x / K));
