
clc;%清除命令窗口
clear;%清除工作区变量
close all;%关闭所有之前打开的图形窗口

% 仿真时间
dt = 0.02;
T = 10;

    k1=[0.1;0.01;0.07];
    k2=[-23.3;-5;-2.4];
    [t_real,y_real,theta_real]=dynamics(k1,k2);

% 循环产生运动
for t = 0:dt:T

   

     y = interp1(t_real, y_real, t, 'spline');
    theta = interp1(t_real, theta_real, t, 'spline');

    %调用动画函数
    %drawPendulum([y;theta;t]);

    %控制动画速度
    %pause(dt);

end
figure(2);
plot(t_real,y_real,'b','LineWidth',1.5);
xlabel('时间 (s)');
ylabel('小车位置 y (m)');
title('小车位置响应曲线');
grid on;

% 绘制摆杆角度响应曲线
figure(3);
plot(t_real,theta_real*180/pi,'r','LineWidth',1.5);
hold on;
yline(0,'b--','目标角度');
xlabel('时间 (s)');
ylabel('摆杆角度 (°)');
title('摆杆角度响应曲线');
legend('实际角度','目标角度');
grid on;
xlim([0 T]);