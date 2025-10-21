%% beta, gamma
delta_t = 0.001; % days
maxT = 365; % days
beta = 5e-7; 
gamma = 5e-2;
N = 1e6; % initial population
Ii = 10; % initial infected population

t = 0:delta_t:maxT;
I = zeros(1,length(t));
S = zeros(1,length(t));
R = zeros(1,length(t));
I(1) = Ii/N;
S(1) = (N-Ii)/N;

for i=1:length(t)-1
    dIdt = (beta*N*(S(i))-gamma)*I(i); 
    I(i+1) = I(i) + dIdt * delta_t;
    dSdt = -beta*N*I(i)*(S(i));
    S(i+1) = S(i) + dSdt * delta_t;
    dRdt = gamma*I(i);
    R(i+1) = R(i) + dRdt * delta_t;
end

fig1 = figure(1);
plot(S, I)
hold on
plot([gamma/(beta*N)  gamma/(beta*N)],[0 1],':r'); % null cline of I
plot([0,1], [0 0], ':r') % null cline of I & R
hold off
xlabel('Suscept (fractional population)')
ylabel('Infect (fractional population)')
title('SIR Infection Dynamics')

fig2 = figure(2);
plot(t,S,'-r');
hold on
plot(t,I,'-b');
plot(t,R,'-g');
hold off;
xlabel('Time (days)')
ylabel('Fractional Population')
title('SIR Model (fractional population)');
legend('Susceptible','Infected', 'Recovered');

%% 10beta, gamma
delta_t = 0.001; % days
maxT = 365; % days
beta = 5e-6; 
gamma = 5e-2;
N = 1e6; % initial population
Ii = 10; % initial infected population

t = 0:delta_t:maxT;
I = zeros(1,length(t));
S = zeros(1,length(t));
R = zeros(1,length(t));
I(1) = Ii/N;
S(1) = (N-Ii)/N;

for i=1:length(t)-1
    dIdt = (beta*N*(S(i))-gamma)*I(i); 
    I(i+1) = I(i) + dIdt * delta_t;
    dSdt = -beta*N*I(i)*(S(i));
    S(i+1) = S(i) + dSdt * delta_t;
    dRdt = gamma*I(i);
    R(i+1) = R(i) + dRdt * delta_t;
end

fig1 = figure(1);
plot(S, I)
hold on
plot([gamma/(beta*N)  gamma/(beta*N)],[0 1],':r'); % null cline of I
plot([0,1], [0 0], ':r') % null cline of I & R
hold off
xlabel('Suscept (fractional population)')
ylabel('Infect (fractional population)')
title('SIR Infection Dynamics')

fig2 = figure(2);
plot(t,S,'-r');
hold on
plot(t,I,'-b');
plot(t,R,'-g');
hold off;
xlabel('Time (days)')
ylabel('Fractional Population')
title('SIR Model (fractional population)');
legend('Susceptible','Infected', 'Recovered');

%% 10beta, 10gamma
delta_t = 0.001; % days
maxT = 365; % days
beta = 5e-6; 
gamma = 5e-1;
N = 1e6; % initial population
Ii = 10; % initial infected population

t = 0:delta_t:maxT;
I = zeros(1,length(t));
S = zeros(1,length(t));
R = zeros(1,length(t));
I(1) = Ii/N;
S(1) = (N-Ii)/N;

for i=1:length(t)-1
    dIdt = (beta*N*(S(i))-gamma)*I(i); 
    I(i+1) = I(i) + dIdt * delta_t;
    dSdt = -beta*N*I(i)*(S(i));
    S(i+1) = S(i) + dSdt * delta_t;
    dRdt = gamma*I(i);
    R(i+1) = R(i) + dRdt * delta_t;
end

fig1 = figure(1);
plot(S, I)
hold on
plot([gamma/(beta*N)  gamma/(beta*N)],[0 1],':r'); % null cline of I
plot([0,1], [0 0], ':r') % null cline of I & R
hold off
xlabel('Suscept (fractional population)')
ylabel('Infect (fractional population)')
title('SIR Infection Dynamics')

fig2 = figure(2);
plot(t,S,'-r');
hold on
plot(t,I,'-b');
plot(t,R,'-g');
hold off;
xlabel('Time (days)')
ylabel('Fractional Population')
title('SIR Model (fractional population)');
legend('Susceptible','Infected', 'Recovered');

%% 0.1beta, gamma
delta_t = 0.001; % days
maxT = 365; % days
beta = 5e-8; 
gamma = 5e-2;
N = 1e6; % initial population
Ii = 10; % initial infected population

t = 0:delta_t:maxT;
I = zeros(1,length(t));
S = zeros(1,length(t));
R = zeros(1,length(t));
I(1) = Ii/N;
S(1) = (N-Ii)/N;

for i=1:length(t)-1
    dIdt = (beta*N*(S(i))-gamma)*I(i); 
    I(i+1) = I(i) + dIdt * delta_t;
    dSdt = -beta*N*I(i)*(S(i));
    S(i+1) = S(i) + dSdt * delta_t;
    dRdt = gamma*I(i);
    R(i+1) = R(i) + dRdt * delta_t;
end

fig1 = figure(1);
plot(S, I)
hold on
plot([gamma/(beta*N)  gamma/(beta*N)],[0 1],':r'); % null cline of I
plot([0,1], [0 0], ':r') % null cline of I & R
hold off
xlabel('Suscept (fractional population)')
ylabel('Infect (fractional population)')
title('SIR Infection Dynamics')

fig2 = figure(2);
plot(t,S,'-r');
hold on
plot(t,I,'-b');
plot(t,R,'--g');
hold off;
xlabel('Time (days)')
ylabel('Fractional Population')
title('SIR Model (fractional population)');
legend('Susceptible','Infected', 'Recovered');
%% beta, 10gamma
delta_t = 0.001; % days
maxT = 365; % days
beta = 5e-7; 
gamma = 5e-1;
N = 1e6; % initial population
Ii = 10; % initial infected population

t = 0:delta_t:maxT;
I = zeros(1,length(t));
S = zeros(1,length(t));
R = zeros(1,length(t));
I(1) = Ii/N;
S(1) = (N-Ii)/N;

for i=1:length(t)-1
    dIdt = (beta*N*(S(i))-gamma)*I(i); 
    I(i+1) = I(i) + dIdt * delta_t;
    dSdt = -beta*N*I(i)*(S(i));
    S(i+1) = S(i) + dSdt * delta_t;
    dRdt = gamma*I(i);
    R(i+1) = R(i) + dRdt * delta_t;
end

fig1 = figure(1);
plot(S, I)
hold on
plot([gamma/(beta*N)  gamma/(beta*N)],[0 1],':r'); % null cline of I
plot([0,1], [0 0], ':r') % null cline of I & R
hold off
xlabel('Suscept (fractional population)')
ylabel('Infect (fractional population)')
title('SIR Infection Dynamics')

fig2 = figure(2);
plot(t,S,'-r');
hold on
plot(t,I,'-b');
plot(t,R,'--g');
hold off;
xlabel('Time (days)')
ylabel('Fractional Population')
title('SIR Model (fractional population)');
legend('Susceptible','Infected', 'Recovered');

