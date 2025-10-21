%% simple growth
time = 1:24;
N0 = 1; % initial bacterial population
tau = 20/60; % 20 minutes converted to hours
pop = N0 * 2.^(time./tau);
plot(time,pop)
xlabel('Time (hours)')
ylabel('E. coli population')
title('E. coli Simple Exponential Growth')

% calculate final volume
pop(24)
vol = (pop(24) * 2E-6 * (1E-6)^2) * 1000 % bacterial volume in liters

%% experimental biologist
time2 = 1:8;
N02 = 100;
tau2 = 20/60; % 20 minutes in hours
pop2 = N02 * 2.^(time2./tau2);

vol2 = (pop2(8) * 2E-6 * 1E-6) * 1000 % bacterial volume in liters

%%
% simple exponential model
time3 = 1:24;
N03 = 100; % initial bacterial population
tau3 = 20/60; % 20 minutes converted to hours
pop3 = N03 * 2.^(time3./tau3);

% logistic model
medium = 1; % liters of liquid medium
K = 1E9 * medium*1000; % calculate K, carrying capacity
Ro = 3 * log(2); % calculate Ro
time4 = 1:24;
N04 = 100; % initial bacterial population
pop4 = (K * N04 * exp(Ro.*time4))./(K - N04 + N04 * exp(Ro.*time4))

plot(time3,pop3, 'k')
hold on
plot(time4, pop4, 'r')
xlabel('Time (hours)')
ylabel('E. coli population')
title('E. coli growth modeled exponentially and logistically')
legend({'Simple Exponential Growth Model', 'Logistic Growth Model', 'Forward Euler Model'})
ylim([0, 2E12])
xlim([0,24])
