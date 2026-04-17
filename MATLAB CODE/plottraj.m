clc;
clear;
load('time_R50');
time_R50=time(1:(end-1),1);
load('sbel_R50');
load('sael_R50');
sbel1_R50=sbel(:,1);
sbel2_R50=sbel(:,2);
sbel3_R50=sbel(:,3);
sael1_R50=sael(:,1);
sael2_R50=sael(:,2);
sael3_R50=sael(:,3);
for i=1:(length(sbel)-1)
    sr_R50(i,1)=norm(sbel(i,:)-sael(i,:));
end

load('time_R100');
time_R100=time(1:(end-1),1);
load('sbel_R100');
load('sael_R100');
sbel1_R100=sbel(:,1);
sbel2_R100=sbel(:,2);
sbel3_R100=sbel(:,3);
sael1_R100=sael(:,1);
sael2_R100=sael(:,2);
sael3_R100=sael(:,3);
for i=1:(length(sbel)-1)
    sr_R100(i,1)=norm(sbel(i,:)-sael(i,:));
end

load('time_R200');
time_R200=time(1:(end-1),1);
load('sbel_R200');
load('sael_R200');
sbel1_R200=sbel(:,1);
sbel2_R200=sbel(:,2);
sbel3_R200=sbel(:,3);
sael1_R200=sael(:,1);
sael2_R200=sael(:,2);
sael3_R200=sael(:,3);
for i=1:(length(sbel)-1)
    sr_R200(i,1)=norm(sbel(i,:)-sael(i,:));
end

load('sael_sk1.mat')
sael1_sk1=sael(:,1);
sael2_sk1=sael(:,2);
sael3_sk1=sael(:,3);

load('sael_sk2.mat')
sael1_sk2=sael(:,1);
sael2_sk2=sael(:,2);
sael3_sk2=sael(:,3);

load('sael_sk3.mat')
sael1_sk3=sael(:,1);
sael2_sk3=sael(:,2);
sael3_sk3=sael(:,3);

load('sael_sk4.mat')
sael1_sk4=sael(:,1);
sael2_sk4=sael(:,2);
sael3_sk4=sael(:,3);

load('sael_sk5.mat')
sael1_sk5=sael(:,1);
sael2_sk5=sael(:,2);
sael3_sk5=sael(:,3);

load('sael_sk6.mat')
sael1_sk6=sael(:,1);
sael2_sk6=sael(:,2);
sael3_sk6=sael(:,3);
%{
plot(sael2_R100,-sael3_R100,'LineWidth',1.5);
hold on;
plot(sbel2_R50,-sbel3_R50,'LineWidth',1.5);
hold on;
plot(sbel2_R100,-sbel3_R100,'LineWidth',1.5);
hold on;
plot(sbel2_R200,-sbel3_R200,'LineWidth',1.5);
hold on;
plot(sael2_R100(end),-sael3_R100(end),'kx','MarkerSize',10);
grid on;
title('Missile Trajectory (YZ)');
grid on;
xlabel('Y (m)')
ylabel('Z (m)')
legend('Target','R=5{\times}10^{4}','R=1{\times}10^{5}','R=2{\times}10^{5}','Impact','Location','northeast');
%}
%{
plot(sael1_R100,-sael3_R100,'LineWidth',1.5);
hold on;
plot(sbel1_R50,-sbel3_R50,'LineWidth',1.5);
hold on;
plot(sbel1_R100,-sbel3_R100,'LineWidth',1.5);
hold on;
plot(sbel1_R200,-sbel3_R200,'LineWidth',1.5);
hold on;
plot(sael1_R100(end),-sael3_R100(end),'kx','MarkerSize',10);
grid on;
title('Missile Trajectory (XZ)');
grid on;
xlabel('X (m)')
ylabel('Z (m)')
legend('Target','R=5{\times}10^{4}','R=1{\times}10^{5}','R=2{\times}10^{5}','Impact','Location','southeast');
%}
%{
plot(sael1_R100,sael2_R100,'LineWidth',1.5);
hold on;
plot(sbel1_R50,sbel2_R50,'LineWidth',1.5);
hold on;
plot(sbel1_R100,sbel2_R100,'LineWidth',1.5);
hold on;
plot(sbel1_R200,sbel2_R200,'LineWidth',1.5);
hold on;
plot(sael1_R100(end),sael2_R100(end),'kx','MarkerSize',10);
grid on;
title('Missile Trajectory (XY)');
grid on;
xlabel('X (m)')
ylabel('Y (m)')
legend('Target','R=5{\times}10^{4}','R=1{\times}10^{5}','R=2{\times}10^{5}','Impact','Location','southeast');
%}
%{
subplot(3,1,1);
plot(time_R50,sr_R50,'LineWidth',1.5);
subplot(3,1,2);
plot(time_R100,sr_R100,'LineWidth',1.5);
subplot(3,1,3);
plot(time_R200,sr_R200,'LineWidth',1.5);
grid on;
%}

plot3(sael1_R100,sael2_R100,-sael3_R100,'k-','LineWidth',1.5);
hold on;
%plot3(sbel1_R50,sbel2_R50,-sbel3_R50,'LineWidth',1.5);
%hold on;
plot3(sbel1_R100,sbel2_R100,-sbel3_R100,'b-','LineWidth',1.5);
hold on;
%plot3(sbel1_R200,sbel2_R200,-sbel3_R200,'LineWidth',1.5);
%hold on;
plot3(sael1_R100(end),sael2_R100(end),-sael3_R100(end),'kx','MarkerSize',10);
hold on;
plot3(sael1_sk6,sael2_sk6,-sael3_sk6,'k--','LineWidth',1.5);
grid on;
title('Missile Trajectory');
grid on;
xlabel('X (m)')
ylabel('Y (m)')
zlabel('Z (m)')
%legend('Target','R=5{\times}10^{4}','R=1{\times}10^{5}','R=2{\times}10^{5}','Impact','Location','northeast');
%}
legend('Target','Missile','Impact','Location','northeast')
