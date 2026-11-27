function drawPendulum(u)%输入列向量
% 处理输入
y = u(1);
theta = u(2);
t = u(3);
% 绘图参数
L = 1;
gap = 0.01;%小车基座底部和水平轨道之间的间隙
width = 1.0;%小车的宽度
height = 0.1;%小车的高度

persistent base_handle %让小车能动起来
persistent rod_handle

if t == 0
    figure(1);
    clf;%清除当前图形窗口所有绘画内容

    track_width = 3;%轨道长度

    plot([-track_width,track_width],[0,0],'k');
    hold on;

    base_handle = drawBase(y,width,height,gap,[]);
    rod_handle = drawRod(y,theta,L,gap,height,[]);

    axis([-track_width,track_width,-L,2*track_width-L]);%x轴最小值，x轴最大值，y轴最小值，y轴最大值
    axis equal;
    grid on;

else

    drawBase(y,width,height,gap,base_handle);
    drawRod(y,theta,L,gap,height,rod_handle);

    drawnow;

end

end


% 基座绘制
function handle = drawBase(y,width,height,gap,handle)

X = [y-width/2,y+width/2,y+width/2,y-width/2];
Y = [gap,gap,gap+height,gap+height];

if isempty(handle)
    handle = fill(X,Y,'m');
else
    set(handle,'XData',X,'YData',Y);
end

end


% 摆杆绘制
function handle = drawRod(y,theta,L,gap,height,handle)

X = [y,y+L*sin(theta)];
Y = [gap+height,gap+height+L*cos(theta)];

if isempty(handle)
    handle = plot(X,Y,'g','LineWidth',2);
else
    set(handle,'XData',X,'YData',Y);
end

end