% 清理环境
clear; close all; clc;

%% 定义序列 x[k] 和 h[k]
% x[k] = [1, 2, 0, -1, 3, 2] 对应 k = -2, -1, 0, 1, 2, 3
k_x = -2:3;
x = [1, 2, 0, -1, 3, 2];

% h[k] = [1, -1, 1] 对应 k = 0, 1, 2
k_h = 0:2;
h = [1, -1, 1];

%% 显示原始序列
fprintf('========== 原始序列 ==========\n');
fprintf('x[k]:\n');
for i = 1:length(k_x)
    fprintf('  x[%2d] = %d\n', k_x(i), x(i));
end
fprintf('\nh[k]:\n');
for i = 1:length(k_h)
    fprintf('  h[%2d] = %d\n', k_h(i), h(i));
end
fprintf('\n');

%% (1) 使用 MATLAB 内置函数 conv 计算卷积
% conv 默认从索引 1 开始，需要手动计算正确的 k 范围
y_conv = conv(x, h);  % 卷积结果数值

% 计算卷积结果的索引范围
% 卷积结果 y[k] = x[k] * h[k] 的索引范围：
% k_min = k_x_min + k_h_min = -2 + 0 = -2
% k_max = k_x_max + k_h_max = 3 + 2 = 5
k_y = (k_x(1) + k_h(1)) : (k_x(end) + k_h(end));

% fprintf('========== 卷积结果 y[k] = x[k] * h[k] ==========\n');
% fprintf('索引 k\t\ty[k]\n');
% fprintf('------------------------\n');
% for i = 1:length(k_y)
%     fprintf(' %2d\t\t%3d\n', k_y(i), y_conv(i));
% end
% fprintf('------------------------\n\n');

% %% (2) 手动计算验证（可选，展示卷积过程）
% fprintf('========== 手动计算验证（部分展示） ==========\n');
% fprintf('卷积公式：y[k] = Σ x[m]·h[k-m]\n\n');
% 
% % 计算每个 k 值的卷积（展示详细过程）
% for idx = 1:length(k_y)
%     k_val = k_y(idx);
%     y_val = 0;
%     process_str = sprintf('y[%2d] = ', k_val);
% 
%     for i = 1:length(k_x)
%         m = k_x(i);
%         if (k_val - m) >= k_h(1) && (k_val - m) <= k_h(end)
%             h_idx = find(k_h == (k_val - m));
%             term = x(i) * h(h_idx);
%             y_val = y_val + term;
%             process_str = sprintf('%s + (%d×%d)', process_str, x(i), h(h_idx));
%         end
%     end
%     process_str = strrep(process_str, '+ (', '(');
%     if startsWith(process_str, 'y[')
%         process_str = [process_str(1:7) process_str(9:end)];
%     end
%     fprintf('%s = %d\n', process_str, y_val);
% end
% fprintf('\n');

%% (3) 绘制图形
figure('Position', [100, 100, 1200, 800]);

% 子图1：x[k]
subplot(3, 1, 1);
stem(k_x, x, 'b-', 'LineWidth', 1.5, 'MarkerSize', 8, 'MarkerFaceColor', 'b');
xlabel('k');
ylabel('x[k]');
title('原始序列 x[k]');
grid on;
xlim([-3, 7]);
ylim([-2, 4]);
set(gca, 'XTick', -3:7);

% 子图2：h[k]
subplot(3, 1, 2);
stem(k_h, h, 'r-', 'LineWidth', 1.5, 'MarkerSize', 8, 'MarkerFaceColor', 'r');
xlabel('k');
ylabel('h[k]');
title('冲激响应 h[k]');
grid on;
xlim([-3, 7]);
ylim([-2, 2]);
set(gca, 'XTick', -3:7);

% 子图3：卷积结果 y[k]
subplot(3, 1, 3);
stem(k_y, y_conv, 'g-', 'LineWidth', 1.5, 'MarkerSize', 8, 'MarkerFaceColor', 'g');
xlabel('k');
ylabel('y[k]');
title('卷积结果 y[k] = x[k] * h[k]');
grid on;
xlim([-3, 7]);
ylim([-4, 6]);
set(gca, 'XTick', -3:7);

% % 在每个茎点上添加数值标签
% for i = 1:length(k_y)
%     text(k_y(i), y_conv(i) + 0.3, num2str(y_conv(i)), ...
%          'HorizontalAlignment', 'center', 'FontSize', 10);
% end
% 
% sgtitle('离散序列卷积计算', 'FontSize', 14, 'FontWeight', 'bold');

% %% (4) 额外：展示卷积过程的可视化（翻转滑动演示）
% figure('Position', [100, 100, 1400, 900]);
% sgtitle('卷积过程可视化（翻转滑动）', 'FontSize', 14, 'FontWeight', 'bold');
% 
% % 对每个输出点绘制中间过程
% for idx = 1:length(k_y)
%     k_val = k_y(idx);
% 
%     subplot(3, 4, idx);
% 
%     % 计算翻转并平移后的 h[k-m]
%     h_flipped = fliplr(h);  % 翻转 h
%     k_h_flipped = -fliplr(k_h);  % 翻转后的索引
% 
%     % 平移：m -> k-m，所以平移量为 k_val
%     k_h_shifted = k_h_flipped + k_val;
%     h_shifted = h_flipped;
% 
%     % 绘制 x[m]
%     stem(k_x, x, 'b-', 'LineWidth', 1, 'MarkerSize', 6, 'MarkerFaceColor', 'b');
%     hold on;
% 
%     % 绘制 h[k-m]（翻转并平移后）
%     stem(k_h_shifted, h_shifted, 'r-', 'LineWidth', 1, 'MarkerSize', 6, 'MarkerFaceColor', 'r', 'Marker', 'd');
% 
%     % 标注乘积非零点
%     for i = 1:length(k_x)
%         m = k_x(i);
%         if (k_val - m) >= k_h(1) && (k_val - m) <= k_h(end)
%             plot(m, x(i), 'go', 'MarkerSize', 12, 'LineWidth', 2);
%         end
%     end
% 
%     xlabel('m');
%     ylabel('幅值');
%     title(sprintf('计算 y[%d] = Σ x[m]·h[%d-m]', k_val, k_val));
%     legend('x[m]', 'h[k-m]', '乘积项位置', 'Location', 'best');
%     grid on;
%     xlim([-4, 8]);
%     ylim([-3, 5]);
%     hold off;
% end

% %% 输出最终结果表格
% fprintf('========== 最终结果汇总 ==========\n');
% fprintf('序列 x[k]:\n');
% fprintf('  k:  ');
% for i = 1:length(k_x)
%     fprintf('%3d  ', k_x(i));
% end
% fprintf('\n');
% fprintf('x[k]:');
% for i = 1:length(k_x)
%     fprintf('%3d  ', x(i));
% end
% fprintf('\n\n');
% 
% fprintf('序列 h[k]:\n');
% fprintf('  k:  ');
% for i = 1:length(k_h)
%     fprintf('%3d  ', k_h(i));
% end
% fprintf('\n');
% fprintf('h[k]:');
% for i = 1:length(k_h)
%     fprintf('%3d  ', h(i));
% end
% fprintf('\n\n');
% 
% fprintf('卷积结果 y[k] = x[k] * h[k]:\n');
% fprintf('  k:  ');
% for i = 1:length(k_y)
%     fprintf('%3d  ', k_y(i));
% end
% fprintf('\n');
% fprintf('y[k]:');
% for i = 1:length(k_y)
%     fprintf('%3d  ', y_conv(i));
% end
% fprintf('\n');