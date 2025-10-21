delta_t = 0.001; % days
maxT = 365; % days
beta = 5e-7; 
gamma = 5e-2;
N = 1e6; % initial population
v = 0.8671; % percent of population vaccinated
V = v*N; % number of vaccinated individuals
Ii = 10; % initial infected population

t = 0:delta_t:maxT;
I = zeros(1,length(t));
S = zeros(1,length(t));
R = zeros(1,length(t));
I(1) = Ii/N;
S(1) = (N-V-Ii)/N;

for i=1:length(t)-1
    dIdt = (beta*N*(S(i))-gamma)*I(i); 
    I(i+1) = I(i) + dIdt * delta_t;
    dSdt = -beta*N*I(i)*(S(i));
    S(i+1) = S(i) + dSdt * delta_t;
    dRdt = gamma*I(i);
    R(i+1) = R(i) + dRdt * delta_t;
end

RV = R + v; % total vaccinated + recovered
fig2 = figure(2);
plot(t,S,'-k');
hold on
plot(t,I,'-r');
plot(t, RV, '-b')
plot(t,R,'-g');
hold off;
xlabel('Time (days)')
ylabel('Fractional Population')
title('SIR Model (fractional population)');
legend('Susceptible','Infected', 'Vaxxed + Recovered', 'Recovered');

R(end)
antiR = 1-R;
antiR(end)