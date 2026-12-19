% 清理环境
clear; close all; clc;

%% 离散信号 x[k] = (0.9)^k [sin(0.25π k) + cos(0.25π k)], -20 < k ≤ 20
% 定义 k 的范围：从 -19 到 20（因为 -20 < k，所以最小整数是 -19）
k = -19:20;

% 计算信号值
xk = (0.9).^k .* (sin(0.25 * pi * k) + cos(0.25 * pi * k));

% 绘制离散序列（茎状图）
figure;
stem(k, xk, 'filled', 'LineWidth', 1.5, 'MarkerSize', 4);
xlabel('k (样本序号)');
ylabel('x[k]');
title('离散信号 x[k] = (0.9)^k [sin(0.25πk) + cos(0.25πk)],  -19 ≤ k ≤ 20');
grid on;
xlim([-20, 21]);
ylim([-1.2, 1.2]);

% % 可选：添加零线参考
% hold on;
% plot([-20, 21], [0, 0], 'k--', 'LineWidth', 0.5);
% hold off;
% 
% %% 附加分析：显示部分数值
% fprintf('信号 x[k] 的部分数值：\n');
% fprintf(' k\t\t x[k]\n');
% fprintf('-------------------\n');
% for idx = 1:5:length(k)
%     fprintf(' %2d\t\t %.4f\n', k(idx), xk(idx));
% end