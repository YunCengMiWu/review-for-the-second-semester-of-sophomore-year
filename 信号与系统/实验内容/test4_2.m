% 定义离散系统的分子和分母系数（按 z^-k 的升幂排列）
b = [1, -0.1, -0.3, -0.3, -0.2];
a = [1, 0.1, 0.2, 0.2, 0.5];

% 1. 求系统的零极点并绘制零极点图
zeros_z = roots(b);
poles_z = roots(a);
fprintf('系统的零点为：\n'); disp(zeros_z);
fprintf('系统的极点为：\n'); disp(poles_z);

figure;
zplane(b, a);
title('离散系统的零极点图');

% 判断稳定性
if all(abs(poles_z) < 1)
    fprintf('结论：所有极点均位于单位圆内，系统是稳定的。\n');
else
    fprintf('结论：存在极点不在单位圆内，系统是不稳定的。\n');
end

% 2. 频率响应
figure;
freqz(b, a);
title('系统的频率响应');

% 3. 冲击响应和阶跃响应
figure;
subplot(2,1,1);
impz(b, a);
title('系统的单位冲击响应');

subplot(2,1,2);
stepz(b, a);
title('系统的单位阶跃响应');

% 4. 在输入 x(n) = cos(0.25n)u(n) 下的零状态响应
n = 0:100;                 % 定义时间序列
x = cos(0.25 * n);         % 定义输入信号
y = filter(b, a, x);       % 计算零状态响应

figure;
stem(n, y, 'filled');
title('输入 x(n) = cos(0.25n) 下的零状态响应');
xlabel('n'); ylabel('y(n)');
grid on;