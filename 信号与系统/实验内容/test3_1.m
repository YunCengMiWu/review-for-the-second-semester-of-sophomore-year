% 1. 确定频段范围
L = 153.6;
T1 = 1.2; N1 = 128;
T2 = 0.6; N2 = 256;
n1 = 0:N1-1;
n2 = 0:N2-1;
D = 2*pi/L;

x1 = exp(-0.01*n1*T1).*cos(n1*T1) + 2*exp(-0.02*n1*T1).*cos(1.1*n1*T1);
x2 = exp(-0.01*n2*T2).*cos(n2*T2) + 2*exp(-0.02*n2*T2).*cos(1.1*n2*T2);

X1 = T1 * fftshift(fft(x1));
X2 = T2 * fftshift(fft(x2));

m1 = ceil(-(N1-1)/2) : ceil((N1-1)/2);
m2 = ceil(-(N2-1)/2) : ceil((N2-1)/2);

figure;
plot(m1*2*pi/(N1*T1), abs(X1), '*-', m2*2*pi/(N2*T2), abs(X2), 'o:');
title('确定频段范围：不同采样间隔比较');
xlabel('\omega (rad/s)'); ylabel('|X(j\omega)|');
legend('T=1.2', 'T=0.6');

% 2. 确定截断长度范围
T = 0.075;
N1 = 2048;
N2 = 4096;
n1 = 0:N1-1;
n2 = 0:N2-1;
D1 = 2*pi/(N1*T);
D2 = 2*pi/(N2*T);

x1 = exp(-0.01*n1*T).*cos(n1*T) + 2*exp(-0.02*n1*T).*cos(1.1*n1*T);
x2 = exp(-0.01*n2*T).*cos(n2*T) + 2*exp(-0.02*n2*T).*cos(1.1*n2*T);

X1 = T * fftshift(fft(x1));
X2 = T * fftshift(fft(x2));

m1 = ceil(-(N1-1)/2) : ceil((N1-1)/2);
m2 = ceil(-(N2-1)/2) : ceil((N2-1)/2);

figure;
plot(m1*D1, abs(X1), m2*D2, abs(X2), 'o:');
title('确定截断长度范围：不同点数 N 比较');
xlabel('\omega (rad/s)'); ylabel('|X(j\omega)|');
legend('N=2048', 'N=4096');

% 3. 计算连续信号的频谱
T = 0.075;
N = 4096;
n = 0:N-1;
D = 2*pi/(N*T);

x = exp(-0.01*n*T).*cos(n*T) + 2*exp(-0.02*n*T).*cos(1.1*n*T);
X = T * fftshift(fft(x));

m = ceil(-(N-1)/2) : ceil((N-1)/2);

figure;
plot(m*D, abs(X));
title('最终计算得到的连续信号频谱');
xlabel('\omega (rad/s)'); ylabel('|X(j\omega)|');
grid on;