function F=pid_control(t,X,K1,K2)

Kp1=K1(1);Ki1=K1(2);Kd1=K1(3);
Kp2=K2(1);Ki2=K2(2);Kd2=K2(3);
y=X(1);theta=X(2);y_d=X(3);theta_d=X(4);Iy=X(5);Itheta=X(6);

y_ref=0;

ey=y_ref-y;
ey_d=0-y_d;

theta_ref=Kp1*ey+Ki1*Iy+Kd1*ey_d;

eth=theta_ref-theta;

eth_d=0-theta_d;

F=Kp2*eth+Ki2*Itheta+Kd2*eth_d;
end

