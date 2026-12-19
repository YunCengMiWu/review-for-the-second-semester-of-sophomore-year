% 清理环境
clear; close all; clc;

%% (1) x(t) = e^{-0.1t} sin(2t/3), 0 < t < 30
t1 = linspace(0, 30, 3000);   % 采样点，使曲线平滑
x1 = exp(-0.1 * t1) .* sin(2 * t1 / 3);

figure;
plot(t1, x1, 'b-', 'LineWidth', 1.5);
xlabel('t (s)');
ylabel('x(t)');
title('(1) x(t) = e^{-0.1t} sin(2t/3)');
grid on;
xlim([0, 30]);

%% (2) x(t) = cos(100t) + cos(3000t), -0.1 < t < 0.1
t2 = linspace(-0.1, 0.1, 5000);  % 高采样率捕捉高频分量
x2 = cos(100 * t2) + cos(3000 * t2);

figure;
plot(t2, x2, 'r-', 'LineWidth', 1);
xlabel('t (s)');
ylabel('x(t)');
title('(2) x(t) = cos(100t) + cos(3000t)');
grid on;
xlim([-0.1, 0.1]);

%% (3) x(t) = cos(0.1π t) + cos(0.8π t), 0 < t < 200
t3 = linspace(0, 200, 5000);
x3 = cos(0.1 * pi * t3) + cos(0.8 * pi * t3);

figure;
plot(t3, x3, 'g-', 'LineWidth', 1);
xlabel('t (s)');
ylabel('x(t)');
title('(3) x(t) = cos(0.1π t) + cos(0.8π t)');
grid on;
xlim([0, 200]);

% % 可选：为第三个信号单独展示其包络/拍频现象（局部放大图）
% figure;
% plot(t3, x3, 'g-');
% hold on;
% % 绘制包络近似（两个余弦的和振幅变化）
% envelope = 2 * abs(cos(0.35 * pi * t3));  % 平均频率和差频
% plot(t3, envelope, 'k--', 'LineWidth', 1);
% plot(t3, -envelope, 'k--', 'LineWidth', 1);
% xlabel('t (s)');
% ylabel('x(t)');
% title('(3) 信号及振幅包络（拍频现象）');
% legend('x(t)', '包络', 'Location', 'best');
% grid on;
% xlim([0, 200]);
% hold off;