%% Industrial Control Course Project Part#9
close all
clear
clc
DATA=sim('part9')
figure(1)
subplot 211
plot(t,U,'b')
xlabel('Time(s)')
ylabel('input')
subplot 212
plot(t,Y,'r')
xlabel('Time(s)')
ylabel('output')

%%
DATA=sim('part9')
Input=U;
Output=Y;
ident

%%
Sys1=tf1;
Sys2=tf2;
DATA=sim('part9_2')
figure(10)
plot(t,Y,'b', 'LineWidth',2)
hold on
plot(t,Y1,'--r', 'LineWidth',2)
hold on
plot(t,Y2,'--g', 'LineWidth',2)
xlabel('Time(s)')
ylabel('output (rad/s)')
legend('Main system', 'Sys1', 'Sys2')
