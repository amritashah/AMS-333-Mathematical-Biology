%% Amrita Shah      AMS 333 Homework 1      Fall 2022
%% 1
x = [2 5 1 6];
x1 = zeros(size(x));
x2 = zeros(size(x));
x3 = zeros(size(x));

for i = 1:numel(x)
    x1(i) = x(i) + 16;
end
x1

for j = 1:numel(x)
    x2(j) = sqrt(x(j));
end
x2

for k = 1:numel(x)
    x3(k) = (x(k))^2;
end
x3

%% 2
r = rand(5, 4);
for row = 1:5
    for column = 1:4
        if r(row, column) < 0.2
            r(row, column) = 0;
        else
            r(row, column) = 1;
        end
    end
end
r

%% 3
A = [2 7 9 7; 3 1 5 6; 8 1 2 5];
AA = zeros(size(A));
BB = AA;
EE = zeros(4,3);
for r = 1:3
    for c = 1:4
        AA(r, c) = 1/(A(r, c));
        BB(r, c) = sqrt(A(r, c));
        EE(c, r) = A(r, c);
    end
end

CC = [A(:,2), A(:,4)];

DD = [A(1,:); A(3,:)];

AA
BB
CC
DD
EE

%% 4 (1e-8)
a = 1;
b = 1/sqrt(2);
t = 1/4;
x = 1;
repeats = 0;
while abs(a-b) > 1e-8
    repeats = repeats + 1;
    y = a;
    a = (a+b)/2;
    b = sqrt(b*y);
    t = t - x*(y-a)^2;
    x = 2*x;
end
Pi_est = ((a+b)^2)/(4*t)
repeats

%% 4 (1e-12)
a = 1;
b = 1/sqrt(2);
t = 1/4;
x = 1;
repeats = 0;
while abs(a-b) > 1e-12
    repeats = repeats + 1;
    y = a;
    a = (a+b)/2;
    b = sqrt(b*y);
    t = t - x*(y-a)^2;
    x = 2*x;
end
Pi_est = ((a+b)^2)/(4*t)
repeats

%% 5
F = zeros(1,100);
F(1) = 1; % for N = 0
F(2) = 1; % for N = 1
for n = 3:100
    if F(n-1) <=1000
        F(n) = F(n-1) + F(n-2); 
    else                            % occurs when n=18 (17th term), b/c F(17) (16th term) >1000. 15th term F(16) = 987 <= 1000.
        fprintf('N* = %d \n', n-3)  % returns N* = 15 since the 15th term <= 1000. corresponding value in F is F(n-2).
        break
    end
end

%% 6
x = [2 7 1 6];

x - 1 %a

y = x;
y(:, 2:2:4) = x(:, 2:2:4) + 7 %b

x.^(1/3) %c

x.^4 %d

%% 7
N = 10;
r = 3;
S = sum(r.^(1./(1:N)))
