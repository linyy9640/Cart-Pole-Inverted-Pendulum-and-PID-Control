function [t,y,theta]=dynamics(K1,K2)

theta0=40*pi/180;
y0=0;
theta0_d=0;
y0_d=0;
Iy0=0;Itheta0=0;
options = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
tspan=[0 10];
X0=[y0;theta0;y0_d;theta0_d;Iy0;Itheta0];
[t,X]=ode45(@(t,X)myode(t,X,K1,K2),tspan,X0,options);
y=X(:,1);
theta=X(:,2);
end
function dxdt=myode(t,X,K1,K2) %一定要有t否则报错
M=0.5; %小车质量，单位kg
m=0.1 ;%摆杆质量，单位kg
l=0.25 ;%转轴到摆杆质心距离，单位m
b=0.05 ;%运动阻尼系数，单位N·s/m
J=0.00833 ;%倒立摆转动惯量，单位kg*m·m
g=9.8;%重力加速度，单位m/(s·s)
y=X(1);theta=X(2);y_d=X(3);theta_d=X(4);Iy=X(5);Itheta=X(6);
F=pid_control(t,X,K1,K2);
y_dd=(J*(F-b*y_d+m*l*theta_d^2*sin(theta))-m^2*g*l^2*sin(theta)*cos(theta))/((M+m)*J-m^2*l^2*cos(theta)^2 );
theta_dd=(m*g*l*sin(theta)-m*l*cos(theta)*y_dd )/J;

dxdt=[y_d;theta_d;y_dd;theta_dd;-y;-theta];
end

