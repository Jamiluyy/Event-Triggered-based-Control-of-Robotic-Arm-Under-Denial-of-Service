function [dx,e]=PPETDoS(t,x)
xt=getGlobalx;

xt1 = xt(1);

e=xt1-x(1);

if 32*e^2>abs(x(1))^1.5 && t>0
    setGlobalx(x(1));
    event=1
    t
    dlmwrite('ev.txt', 1, '-append')
else
    dlmwrite('ev.txt', 0, '-append')
end
% u= -10*(x(1)+e)-4*x(2);
% dx=[x(2);
%     -beta(x(2))*gamma*sin(abs(x(1)))+x(1)+u];

beta=13.66;
gamma=0.8;
u= -30*(x(1)+e)-20*x(2);
dx=[x(2);
   beta*(x(2))+gamma*sin(x(1))+u];