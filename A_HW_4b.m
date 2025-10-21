delta_t = 0.001; % days
maxT = 365; % days
beta = 5e-7; 
gamma = 5e-2;
q = 0.8684;
N = 1e6; % initial population
Ii = 10; % initial infected population

t = 0:delta_t:maxT;
U = zeros(1,length(t));
Q = zeros(1,length(t));
S = zeros(1,length(t));
R = zeros(1,length(t));
U(1) = ((1-q)*Ii)/N;
Q(1) = (q*Ii)/N;
S(1) = (N-Ii)/N;

for i=1:length(t)-1
    dSdt = -beta*N*U(i)*S(i);
    S(i+1) = S(i) + dSdt * delta_t;

    dUdt = ((1-q)*beta*N*U(i)*S(i)) - (gamma*U(i)); 
    U(i+1) = U(i) + dUdt * delta_t;

    dQdt = (q*beta*N*U(i)*S(i)) - (gamma*Q(i)); 
    Q(i+1) = Q(i) + dQdt * delta_t;

    dRdt = gamma*(U(i)+Q(i));
    R(i+1) = R(i) + dRdt * delta_t;
end

fig2 = figure(2);
plot(t,S,'-k');
hold on
plot(t,U,'-r');
plot(t,Q,'-b');
plot(t,R,'-g');
hold off;
xlabel('Time (days)')
ylabel('Fractional Population')
title('SIR Model (fractional population)');
legend('Susceptible','Unquarantined Infected', 'Quarantined Infected', 'Recovered');

antiR = 1-R;
R(end)
