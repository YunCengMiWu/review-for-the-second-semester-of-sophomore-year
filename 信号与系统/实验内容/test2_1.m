% 清除环境变量
clear; clc; close all;

% 1. 定义原信号参数
xa = @(t) exp(-500 * abs(t)); % 原信号 xa(t) = e^(-500|t|)
t_func = -0.02:0.00001:0.02;   % 用于绘制“连续”原信号的高密度时间轴
xa_continuous = xa(t_func);

% 采样频率列表 (Hz)
Fs_list = [1000, 2000, 5000];
titles = {'1kHz 采样', '2kHz 采样', '5kHz 采样'};

figure('Color', 'w');

for i = 1:length(Fs_list)
    Fs = Fs_list(i);
    Ts = 1 / Fs;
    
    % 2. 采样过程
    n = -20:20;           % 采样点范围（覆盖主要能量区域）
    t_samples = n * Ts;
    x_samples = xa(t_samples);
    
    % 3. 利用重构公式 (Sinc 插值) 进行重构
    % xr(t) = sum( x(nTs) * sinc((t - nTs)/Ts) )
    xr = zeros(size(t_func));
    for k = 1:length(n)
        xr = xr + x_samples(k) * sinc((t_func - n(k)*Ts) / Ts);
    end
    
    % 4. 绘图比较
    subplot(3, 1, i);
    plot(t_func, xa_continuous, 'k--', 'LineWidth', 1); hold on; % 原信号
    stem(t_samples, x_samples, 'r', 'LineWidth', 1);            % 采样点
    plot(t_func, xr, 'b', 'LineWidth', 1.2);                    % 重构信号
    
    grid on;
    title(titles{i});
    xlabel('t (s)'); ylabel('幅值');
    legend('原信号', '采样点', '重构信号');
    axis([-0.015 0.015 -0.2 1.2]);
end