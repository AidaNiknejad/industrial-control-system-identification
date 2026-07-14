%% Industrial Control Course Project Part#1
close all
clear
clc
a=10;   %STEP input magnitude 
simout=sim('Project_System_MoToR_2016b')

figure(1)
subplot 311
plot(simout.t,simout.u,'b', 'LineWidth',2)
xlabel('Time(s)')
ylabel('u')

subplot 312
plot(simout.t,simout.y, 'r', 'LineWidth',2)
xlabel('Time(s)')
ylabel('y')
subplot 313
plot(simout.t,simout.y_Dless, 'g', 'LineWidth',2)
xlabel('Time(s)')
ylabel('y_{Dless}')

figure (2)  % plot for Dimension less step response 
plot(simout.t,simout.y_Dless, 'g', 'LineWidth',2)
xlabel('Time(s)')
ylabel('y_{Dless}')
xlim([0 10])
ylim([-0.005 0.0125])
grid on


%%   Part 2
%sys1=k/(Tar*S+1)
k=0.01;  % Based on figure (2)
for i=1:length(simout.t)-1
   A00(i)=(k-simout.y_Dless(i))*(simout.t(i+1)-simout.t(i));
end
 A0=sum(A00);
Tar=A0/k;
Sys1=tf(k, [Tar,1]);
 %=========================================================
%sys2=(a/(L*S))*e^(-LS)
 a1=0.0003;% Based on figure (2)
 L=0.045;% Based on figure (2)
 Sys2=tf(a1, [L,0],'InputDelay',L);
%=========================================================
%sys3=(k/(1+T*S))*e^(-LS)
 k=0.01;% Based on figure (3)  0.01
 T=1.15-0.045;% Based on figure (3)  AB
 Sys3=tf(k, [T,1],'InputDelay',L);
%==========================================================
%% part 3

simout2=sim('part2')
 
 figure (4)
 plot(t,Real_Value,'b', 'LineWidth',2)
 hold on
 plot(t,Sys1_out,'--r', 'LineWidth',2)
 hold on
 plot(t,Sys2_out,'--g', 'LineWidth',2)
 hold on
 plot(t,Sys3_out,'--k', 'LineWidth',2)
 xlim([0 10])
ylim([0 0.0125])
xlabel('Time(s)')
ylabel('Output')
legend('Real Value', 'Sys1_{Output}','Sys2_{Output}','Sys3_{Output}')
grid on
%  
%% Part 4  Ziegler and Nichold PID Controller Desgin
%Part 4-1 Time Based Ziegler and Nichold PID Controller Desgin
 %based on fig 3
 L=0.045;
 a=0.003;
 Kp_1=1.2/a;
 Ti_1=2*L;
 Td_1=L/2;
 Tp_1=3.4*L;
 
%Part 4-1 Frequency Based Ziegler and Nichold PID Controller Desgin
figure(5)
nyquist(Sys3)
xlim([-0.001 0.012])
%based on Fig5
Ku=-1/-0.00025;
Tu=2*pi/35;

Kp_2=0.6*Ku;
Ti_2=0.5*Tu;
Td_2=0.125*Tu;
Tp_2=0.85*Tu;

sim('part5')
  

figure(6)  %  controller 
subplot 211
plot (t,Real_Value51,'b')
hold on
plot (t,Sys1_out51,'--r')
hold on
plot (t,Sys2_out51,'--g')
hold on
plot (t,Sys3_out51,'--k')
legend('Main System', 'Sys1_{Output}','Sys2_{Output}','Sys3_{Output}')
xlabel('Time(s)')
ylabel('Output')
title('Time Based Ziegler and Nichold PID Controller')

subplot 212
plot (t,Real_Value52,'b')
hold on
plot (t,Sys1_out52,'--r')
hold on
plot (t,Sys2_out52,'--g')
hold on
plot (t,Sys3_out52,'--k')
legend('Main System', 'Sys1_{Output}','Sys2_{Output}','Sys3_{Output}')
xlabel('Time(s)')
ylabel('Output')
title('Frequency Based  Ziegler and Nichold PID Controller')


figure(8)
subplot 411
plot (t,Real_Value51,'b')
hold on
plot (t,Real_Value52,'--b')
legend('Time Based Ziegler and Nichold PID', 'Frequency Based  Ziegler and Nichold PID')
xlabel('Time(s)')
ylabel('Output')
title('Main system')

subplot 412
plot (t,Sys1_out51,'r')
hold on
plot (t,Sys1_out52,'--r')
legend('Time Based Ziegler and Nichold PID', 'Frequency Based  Ziegler and Nichold PID')
xlabel('Time(s)')
ylabel('Output')
title('Sys1')


subplot 413
plot (t,Sys2_out51,'g')
hold on
plot (t,Sys2_out52,'--g')
legend('Time Based Ziegler and Nichold PID', 'Frequency Based  Ziegler and Nichold PID')
xlabel('Time(s)')
ylabel('Output')
title('Sys2')

subplot 414
plot (t,Sys3_out51,'k')
hold on
plot (t,Sys3_out52,'--k')
legend('Time Based Ziegler and Nichold PID', 'Frequency Based  Ziegler and Nichold PID')
xlabel('Time(s)')
ylabel('Output')
title('Sys3')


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

