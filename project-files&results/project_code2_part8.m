%% Industral Control Course Project Part#8
close all
clear
clc
a=10;   %STEP input magnitude 
simout=sim('part8')

figure(1)
subplot 311
plot(t,u,'b', 'LineWidth',2)
xlabel('Time(s)')
ylabel('u')

subplot 312
plot(t,y, 'r', 'LineWidth',2)
xlabel('Time(s)')
ylabel('y')
subplot 313
plot(t,y_Dless, 'g', 'LineWidth',2)
xlabel('Time(s)')
ylabel('y_{Dless}')

figure (2)  % plot for Dimension less step response 
plot(t,y_Dless, 'g', 'LineWidth',2)
xlabel('Time(s)')
ylabel('y_{Dless}')
xlim([0 10])
ylim([-0.05 0.1])
grid on


%%  8- Part 2
 
 a1=0.01;% Based on figure (2)
 L=1;% Based on figure (2)
 Sys2=tf(a1, [L,0],'InputDelay',L);
%=========================================================
%sys3=(k/S(1+T*S))*e^(-LS)
 k=0.01;% Based on figure (3)  0.01
  T=0.1107;% Based on figure (3)  AB
  L3=0.889;
  Sys3=tf(k, [T,1,0],'InputDelay',L3);
%==========================================================
%% part 3

simout2=sim('part8_3')
 
 figure (4)
 plot(t,Real_Value,'b', 'LineWidth',2)
 hold on
 plot(t,Sys2_out,'--g', 'LineWidth',2)
 hold on
 plot(t,Sys3_out,'--k', 'LineWidth',2)
 xlim([0 10])
ylim([0 0.1])
xlabel('Time(s)')
ylabel('Output')
legend('Real Value','G1_{Output}','G2_{Output}')
grid on
%  
%% Part 4  Ziegler and Nichold PID Controller Desgin
%Part 4-1 Time Based Ziegler and Nichold PID Controller Desgin
 %based on fig 3
 L=1;
 a1=0.01;
 Kp_1=1.2/a1;
 Ti_1=2*L;
 Td_1=L/2;
 Tp_1=3.4*L;
 
% Frequency Based Ziegler and Nichold PID Controller Desgin
figure(21)
nyquist(Sys3)
Ku=-1/-0.0062;
Tu=2*pi/1.6;
Kp_2=0.6*Ku;
Ti_2=0.5*Tu;
Td_2=0.125*Tu;
Tp_2=0.85*Tu;

sim('part8_5')
%%

  

figure(6)  %  controller 
subplot 211
plot (t,Main_pid1,'b')
hold on
plot (t,G1_pid1,'--g')
hold on
plot (t,G2_pid1,'--k')
legend('Main System','G1_{Output}','G2_{Output}')
xlabel('Time(s)')
ylabel('Output')
title('Time Based Ziegler and Nichold PID Controller')

subplot 212
plot (t,Main_pid2,'b')
hold on
plot (t,G1_pid2,'--g')
hold on
plot (t,G2_pid2,'--k')
legend('Main System','G1_{Output}','G2_{Output}')
xlabel('Time(s)')
ylabel('Output')
title('Frequency Based  Ziegler and Nichold PID Controller')

%%
figure(7)  %  controller 
subplot 311
plot (t,Main_pid1,'b')
hold on
plot (t,Main_pid2,'--r')
legend('PID_1','PID_2')
xlabel('Time(s)')
ylabel('Output')
title('Main System Response')

subplot 312
plot (t,G1_pid1,'g')
hold on
plot (t,G1_pid2,'--r')
legend('PID_1','PID_2')
xlabel('Time(s)')
ylabel('Output')
title('G1 System Response')

subplot 313
plot (t,G2_pid1,'k')
hold on
plot (t,G2_pid2,'--r')
legend('PID_1','PID_2')
xlabel('Time(s)')
ylabel('Output')
title('G2 System Response')






%% Part 6 Ziegler and Nichold PID Controller and Disterbance
%Part 4-1 Time Based Ziegler and Nichold PID Controller 

sim('part6')
figure (9)
title('Frequency Based Ziegler and Nichold PID')
subplot 411
plot(t, D_in, 'r')
xlabel('Time(s)')
ylabel('Disterbance (v)')

subplot 412
plot(t, Main_PID1_No_D, 'b')
hold on
plot(t, Main_PID1_D_in, '--k')
xlabel('Time(s)')
ylabel('output (rad/s)')
legend('No disterbance', 'by input disterbance')


subplot 413
plot(t, D_out, 'r')
xlabel('Time(s)')
ylabel('Disterbance(rad/s)')

subplot 414
plot(t, Main_PID1_No_D, 'b')
hold on
plot(t, Main_PID1_D_out, '--k')
xlabel('Time(s)')
ylabel('output (rad/s)')
legend('No disterbance', 'by output disterbance')


figure (10)
title('Time Based Ziegler and Nichold PID')
subplot 411
plot(t, D_in, 'r')
xlabel('Time(s)')
ylabel('Disterbance (v)')

subplot 412
plot(t, Main_PID2_No_D, 'b')
hold on
plot(t, Main_PID2_D_in, '--k')
xlabel('Time(s)')
ylabel('output (rad/s)')
legend('No disterbance', 'by input disterbance')

subplot 413
plot(t, D_out, 'r')
xlabel('Time(s)')
ylabel('Disterbance(rad/s)')

subplot 414
plot(t, Main_PID2_No_D, 'b')
hold on
plot(t, Main_PID2_D_out, '--k')
xlabel('Time(s)')
ylabel('output (rad/s)')
legend('No disterbance', 'by output disterbance')


figure (11)
title('compairing two controllers')
subplot 211
title('By Input Disterbances')
plot(t, Main_PID1_D_in, '--k')
hold on
plot(t, Main_PID2_D_in, '--r')
legend('Time Based Ziegler and Nichold PID ', 'ferequency based Ziegler and Nichold PID')

subplot 212
title('By output Disterbances')
plot(t, Main_PID1_D_out, '--k')
hold on
plot(t, Main_PID2_D_out, '--r')
legend('Time Based Ziegler and Nichold PID ', 'ferequency based Ziegler and Nichold PID')

