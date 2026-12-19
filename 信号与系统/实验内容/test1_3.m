% 清理环境
clear; close all; clc;

%% 信号定义：x[k] = 0.5^k * u[k]，k >= 0
% u[k] 是单位阶跃序列，所以信号定义为：
% x[k] = 0.5^k, k = 0, 1, 2, ...
% x[k] = 0, k < 0

%% (1) 计算信号总能量
% 离散信号能量公式：E_total = sum_{k=-∞}^{∞} |x[k]|^2
% 对于 x[k] = 0.5^k (k>=0)，能量为几何级数：
% E_total = sum_{k=0}^{∞} (0.5^2)^k = sum_{k=0}^{∞} (0.25)^k
% 无穷等比级数求和：首项 a=1，公比 r=0.25，和 S = a/(1-r) = 1/(1-0.25) = 1/0.75 = 4/3

% 解析计算精确值
E_total_exact = 4/3;
E_total_numeric = 4/3;  % 1.333333333333333

fprintf('========== (1) 信号总能量 ==========\n');
fprintf('解析解：E_total = 4/3 ≈ %.15f\n', E_total_exact);
fprintf('------------------------------------\n\n');

%% (2) 计算前10点、前20点和前30点的能量及其占总能量的百分比
% 前N点能量：E_N = sum_{k=0}^{N-1} (0.5^k)^2 = sum_{k=0}^{N-1} (0.25)^k
% 有限等比级数求和：S_N = (1 - r^N) / (1 - r)，其中 r=0.25

% 定义要计算的点数
N_values = [10, 20, 30];

fprintf('========== (2) 部分能量及百分比 ==========\n');
fprintf('点数N\t\t能量E_N\t\t\t占总能量百分比\n');
fprintf('---------------------------------------------------\n');

for N = N_values
    % 解析计算前N点能量
    r = 0.25;
    E_N = (1 - r^N) / (1 - r);
    
    % 计算百分比
    percentage = (E_N / E_total_exact) * 100;
    
    fprintf('%d\t\t%.15f\t%.6f%%\n', N, E_N, percentage);
end

fprintf('---------------------------------------------------\n\n');

%% 验证：直接累加计算（与解析结果对比）
fprintf('========== 数值验证（直接累加） ==========\n');

% 计算足够多项直到能量收敛
max_k = 100;
k_vals = 0:max_k;
x_vals = 0.5.^k_vals;
energy_vals = x_vals.^2;

% 累加能量
cumulative_energy = cumsum(energy_vals);

fprintf('直接累加验证（与解析公式对比）：\n');
for N = N_values
    E_N_direct = sum(energy_vals(1:N));  % 前N个点（k=0到N-1）
    E_N_formula = (1 - 0.25^N) / (1 - 0.25);
    diff = abs(E_N_direct - E_N_formula);
    fprintf('N=%2d: 直接累加=%.15f, 公式=%.15f, 差值=%.2e\n', ...
            N, E_N_direct, E_N_formula, diff);
end

%% 可视化：能量累积过程
figure;
plot(0:max_k, cumulative_energy, 'b-', 'LineWidth', 1.5);
hold on;
% 绘制总能量参考线
yline(E_total_exact, 'r--', 'LineWidth', 1.5);
% 标记部分能量点
for N = N_values
    plot(N-1, cumulative_energy(N), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
    text(N-1, cumulative_energy(N)+0.02, sprintf('N=%d: %.2f%%', N, ...
         (cumulative_energy(N)/E_total_exact)*100), 'HorizontalAlignment', 'center');
end
xlabel('k（样本序号）');
ylabel('累积能量 E_N');
title('信号能量累积曲线');
legend('累积能量', '总能量 E_{total}=4/3', 'Location', 'southeast');
grid on;
xlim([0, 50]);
hold off;

%% 输出详细结果表格
fprintf('\n========== 最终结果汇总 ==========\n');
fprintf('信号：x[k] = 0.5^k u[k]\n');
fprintf('总能量 E_total = 4/3 ≈ %.15f\n\n', E_total_exact);
fprintf('┌─────────┬──────────────────────┬─────────────────┐\n');
fprintf('│ 前N点   │ 能量 E_N             │ 占总能量百分比  │\n');
fprintf('├─────────┼──────────────────────┼─────────────────┤\n');
for N = N_values
    E_N = (1 - 0.25^N) / (1 - 0.25);
    fprintf('│ N=%2d    │ %.15f │ %.6f%%        │\n', N, E_N, (E_N/E_total_exact)*100);
end
fprintf('└─────────┴──────────────────────┴─────────────────┘\n');