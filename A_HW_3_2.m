deltaTau = 0.01; % time step (days)
maxT = 365*3.5; % maximum time (3.5 years in days)
R_initial = 200; % initial rabbit population
F_initial = 50; % initial fox population

R0_prey = 0.04;
alpha = R0_prey;
K = 10000;
h = 0.2;
R0_pred = 0.2;
gamma = 0.0005;
s = gamma;
epsilon = 0.1;

t = 0:deltaTau:maxT;
R = zeros(size(t));
F = zeros(size(t));
numIterations = maxT/deltaTau; % = 36500

R(1) = R_initial; % at time t=0
F(1) = F_initial; % at time t=0

for i = 1:numIterations % for times t= 1 to 36500
     R(i+1) = R(i) + ( ( (alpha * (1 - R(i)/K) * R(i)) - (((s * R(i))/(1+(s*h*R(i)))) * F(i) ) ) * deltaTau);
     F(i+1) = F(i) + ( ( (epsilon * ((s * R(i))/(1+(s*h*R(i)))) * F(i) ) - (R0_pred * F(i) ) ) * deltaTau);
end 

fig1 = figure(1);
plot(t, R, 'b')
hold on
plot(t, F, 'r')
xlabel('Time (days)')
ylabel('Population (per km^2)')
title('Rabbit & Fox Populations vs. Time')
legend({'Rabbit', 'Fox'})
hold off

fig2 = figure(2);
max_U = max(R);
max_V = max(F);
N = 20;
range_U = 0:(max_U/N):max_U;
range_V = linspace(0,max_V,N+1);
[UU, VV] = meshgrid(range_U, range_V);
vel_U = alpha .* (1 - UU./K).*UU - ((s*UU)./(1+(s*h*UU))).*VV;
vel_V = epsilon*((s*UU)./(1+(s*h*UU))).*VV - R0_pred.*VV;
quiver(range_U, range_V, vel_U, vel_V, 0.5)
xlabel('Number of Rabbits (per km^2)')
ylabel('Number of Foxes (per km^2)')
title('Fox Population vs. Rabbit Population')
hold on
plot(R, F)
hold off


R(end)
F(end)
    