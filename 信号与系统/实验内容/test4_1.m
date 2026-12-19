% 定义系统函数的分子和分母系数
num = [2, 8, 6];
den = [1, 4, 14, 20];

% 1. 求系统的零极点并绘制零极点图
zeros_sys = roots(num);
poles_sys = roots(den);
fprintf('系统的零点为：\n'); disp(zeros_sys);
fprintf('系统的极点为：\n'); disp(poles_sys);

figure;
pzmap(tf(num, den));
title('系统的零极点图');

% 判断稳定性
if all(real(poles_sys) < 0)
    fprintf('结论：所有极点均位于左半平面，系统是稳定的。\n');
else
    fprintf('结论：存在极点不在左半平面，系统是不稳定的。\n');
end

% 2. 频率响应
figure;
freqs(num, den);
title('系统的频率响应');

% 3. 冲击响应和阶跃响应
figure;
subplot(2,1,1);
impulse(tf(num, den));
title('系统的单位冲击响应');

subplot(2,1,2);
step(tf(num, den));
title('系统的单位阶跃响应');

% 4. 在输入 x(t) = cos(0.5t)u(t) 下的零状态响应
t = 0:0.01:50; % 定义时间范围
x = cos(0.5 * t); % 定义输入信号
y = lsim(tf(num, den), x, t);

figure;
plot(t, y);
title('输入 x(t) = cos(0.5t) 下的零状态响应');
xlabel('时间 (t)'); ylabel('响应 y(t)');
grid on;