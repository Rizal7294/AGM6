clc;
clear;

data_traj=konversi_data('traj.asc',10,5);

%Ambil Data Waktu
time=ambil_data_variabel(data_traj,1,1,8);

sael1=ambil_data_variabel(data_traj,4,2,8);
sael2=ambil_data_variabel(data_traj,4,3,8);
sael3=ambil_data_variabel(data_traj,4,4,8);
thetax=ambil_data_variabel(data_traj,5,4,8)*0.0174533;
psix=ambil_data_variabel(data_traj,5,3,8)*0.0174533;
%data_aircraft=[sael2(1:876) sael1(1:876) -sael3(1:876) thetax(1:876) psix(1:876) zeros(876,1)];

sbel1=ambil_data_variabel(data_traj,2,2,8);
sbel2=ambil_data_variabel(data_traj,2,3,8);
sbel3=ambil_data_variabel(data_traj,2,4,8);
phi=ambil_data_variabel(data_traj,2,1,8);
theta=ambil_data_variabel(data_traj,1,5,8);
psi=ambil_data_variabel(data_traj,1,4,8);
%data_missile=[sbel2(1:876) sbel1(1:876) -sbel3(1:876) theta(1:876) psi(1:876) phi(1:876)];
sbel=[sbel1 sbel2 sbel3];
sael=[sael1 sael2 sael3];
save('time_R100.mat','time');
save('sbel_R100.mat','sbel');
save('sael_R100.mat','sael');


plot3(sbel1,sbel2,-sbel3,'LineWidth',1.5);
hold on;
plot3(sael1,sael2,-sael3,'LineWidth',1.5);
hold on;
plot3(sael1(end),sael2(end),-sael3(end),'kx','MarkerSize',10);
grid on;


%{
new_object('aircraft_traj.mat',data_aircraft,...
'model','f-16.mat','scale',100,...
'edge',[0 0 0],'face',[0 0 0],'alpha',1,...
'path','on','pathcolor','b','pathwidth',1);

new_object('missile_traj.mat',data_missile,...
'model','missile.mat','scale',150,...
'edge',[0 0 0],'face',[0 0 0],'alpha',1,...
'path','on','pathcolor','r','pathwidth',1);

flypath('aircraft_traj.mat','missile_traj.mat',...
'animate','off','step',300,...
'axis','on','axiscolor',[0 0 0],'color',[1 1 1],...
'font','Georgia','fontsize',6,...
'view',[45 30],'window',[800 600],...
'xlim',[-2e4 1.5e4],'ylim',[-1e4 1e4],'zlim',[0 1.5e4],...
'output','tbm_example.png');
%}

