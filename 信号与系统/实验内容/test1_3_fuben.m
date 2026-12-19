syms k;
x = sym(0.5)^k;
total_s = symsum(x^2,k,0,inf);
disp("信号的总能量为：");
format long;%设置高精度显示
disp(double(total_s));
Lst = [10,20,30];
for n = Lst
s = symsum(x^2,k,0,n - 1);
percent=(s/total_s)*100;
fprintf('前%d信号的能量为%.15f,占总能量为%.15f\n',n,double(s),double(percent));
end