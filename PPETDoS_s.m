clc; clear all; close all;
setGlobalx(3)
tspan=0:0.02:5;
[t x]= ode45(@PPETDoS, tspan, [3 3]);
u=t*0;
for i=1:length(t)
    if 32*x(i,1)^2>abs(x(i,1))^1.5
        u(i)=-30*(x(i,1))-20*x(i,2);
    else
        u(i)=0;
    end
end
 figure(1)
% Define your intervals 
intervals = [0 0.5; 1 1.6; 2 2.8; 3 3.5; 4 4.3; 4.8 5];
% Plot the vertical strips
for k = 1:size(intervals, 1)
    start_point = intervals(k, 1);
    width = intervals(k, 2) - intervals(k, 1);
    rectangle('Position', [start_point, 0, width, 1], 'FaceColor', [0.7, 0.7, 0.7]);
end
hold off;
hold on
x1=x(:,1);
x2=x(:,2);
plot(t,x1,'r', 'LineWidth', 2)
hold on
plot(t,x2,'b', 'LineWidth', 2)
hold on
ev=dlmread('ev.txt');
 evv = ev(1:251,1);
plot(t,evv)
title(' Evolution of state');
xlabel('time') 
ylabel('x') 
 % legend( 'X1', 'X2', 'Event', 'DoS');
figure(2)
plot(t,u,'b', 'LineWidth', 2)
legend('Control Input');
figure(3)
 ev=dlmread('ev.txt');
 evv = ev(1:251,1);
stem(evv)
figure (4)
plot(t, evv)

% added by jameel
figure(5)
x1=x(:,1);
x2=x(:,2);
plot(t,x1,'r', 'LineWidth', 2)
hold on
plot(t,x2,'b', 'LineWidth', 2)
legend('X1', 'X2')
