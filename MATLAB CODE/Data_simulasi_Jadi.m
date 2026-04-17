clc;
clear;

%Konversi data
data_plot1=konversi_data('plot1.asc',27,5);

%Ambil Data Waktu
time=ambil_data_variabel(data_plot1,1,1,25);
time_monte=ambil_data_monte(time,1,1244);
n=length_data(time_monte,1);

%Ambil data kasar
ancomx=ambil_data_variabel(data_plot1,14,1,25)*9.80675445;
alcomx=ambil_data_variabel(data_plot1,14,2,25)*9.80675445;
an_real=ambil_data_variabel(data_plot1,5,4,25);
al_real=ambil_data_variabel(data_plot1,5,3,25);
sbel1=ambil_data_variabel(data_plot1,4,4,25);
sbel2=ambil_data_variabel(data_plot1,4,5,25);
sbel3=ambil_data_variabel(data_plot1,5,1,25);

fspb2=ambil_data_variabel(data_plot1,5,3,25);
fspb3=ambil_data_variabel(data_plot1,5,4,25);
fspcb2=ambil_data_variabel(data_plot1,13,3,25);
fspcb3=ambil_data_variabel(data_plot1,13,4,25);
wbeb2=ambil_data_variabel(data_plot1,4,2,25);
wbeb3=ambil_data_variabel(data_plot1,4,3,25);
wbecb2=ambil_data_variabel(data_plot1,12,3,25);
wbecb3=ambil_data_variabel(data_plot1,12,4,25);
xnhat1=ambil_data_variabel(data_plot1,25,2,25);
xlhat1=ambil_data_variabel(data_plot1,25,4,25);
xnhat2=ambil_data_variabel(data_plot1,25,3,25);
xlhat2=ambil_data_variabel(data_plot1,25,5,25);
msltime=ambil_data_variabel(data_plot1,1,3,25);
%Ambil data per monte
ancomx_monte=ambil_data_monte(ancomx,1,1244);
alcomx_monte=ambil_data_monte(alcomx,1,1244);
an_real_monte=ambil_data_monte(an_real,1,1244);
al_real_monte=ambil_data_monte(al_real,1,1244);
sbel1_monte=ambil_data_monte(sbel1,1,1244);
sbel2_monte=ambil_data_monte(sbel2,1,1244);
sbel3_monte=ambil_data_monte(sbel3,1,1244);

fspb2_monte=ambil_data_monte(fspb2,1,1244);
fspb3_monte=ambil_data_monte(fspb3,1,1244);
fspcb2_monte=ambil_data_monte(fspcb2,1,1244);
fspcb3_monte=ambil_data_monte(fspcb3,1,1244);
wbeb2_monte=ambil_data_monte(wbeb2,1,1244);
wbeb3_monte=ambil_data_monte(wbeb3,1,1244);
wbecb2_monte=ambil_data_monte(wbecb2,1,1244);
wbecb3_monte=ambil_data_monte(wbecb3,1,1244);
xnhat1_monte=ambil_data_monte(xnhat1,1,1244);
xlhat1_monte=ambil_data_monte(xlhat1,1,1244);
xnhat2_monte=ambil_data_monte(xnhat2,1,1244);
xlhat2_monte=ambil_data_monte(xlhat2,1,1244);
msltime_monte=ambil_data_monte(msltime,1,1244);
%Data ringkas
%for i=1:1
ancomx_monte(n(1):end,:)=[];
alcomx_monte(n(1):end,:)=[];
an_real_monte(n(1):end,:)=[];
al_real_monte(n(1):end,:)=[];
time_monte(n(1):end,:)=[];

sbel1_monte(n(1):end,:)=[];
sbel2_monte(n(1):end,:)=[];
sbel3_monte(n(1):end,:)=[];

fspb2_monte(n(1):end,:)=[];
fspb3_monte(n(1):end,:)=[];
fspcb2_monte(n(1):end,:)=[];
fspcb3_monte(n(1):end,:)=[];
wbeb2_monte(n(1):end,:)=[];
wbeb3_monte(n(1):end,:)=[];
wbecb2_monte(n(1):end,:)=[];
wbecb3_monte(n(1):end,:)=[];
xnhat1_monte(n(1):end,:)=[];
xlhat1_monte(n(1):end,:)=[];
xnhat2_monte(n(1):end,:)=[];
xlhat2_monte(n(1):end,:)=[];
msltime_monte(n(1):end,:)=[];
%end
error1=ancomx_monte+an_real_monte;
error2=alcomx_monte-al_real_monte;
error_anhat=-xnhat2_monte+fspb3_monte;
error_an=(-fspcb3_monte)+fspb3_monte;
error_alhat=xlhat2_monte-fspb2_monte;
error_al=(fspcb2_monte)-fspb2_monte;
error_qqhat=xnhat1_monte-wbeb2_monte;
error_qq=(wbecb2_monte)-wbeb2_monte;
error_rrhat=xlhat1_monte-wbeb3_monte;
error_rr=(wbecb3_monte)-wbeb3_monte;

%Mean
mean_en=mean(abs(error1(51:end-2,1)))
mean_el=mean(abs(error2(51:end-2,1)))
sqrt(mean(error_anhat.^2));
sqrt(mean(error_an.^2));
sqrt(mean(error_alhat.^2));
sqrt(mean(error_al.^2));
sqrt(mean(error_qqhat.^2));
sqrt(mean(error_qq.^2));
sqrt(mean(error_rrhat.^2));
sqrt(mean(error_rr.^2));
mean(time_monte(end,:));
%msltime_monte(end,43:50)=[20.9580 20.9610 20.9610 20.960 20.957 20.961 20.963 20.9580];
mean(msltime_monte(end,:))

w=zeros(1,50)+1;
mu_an=mean(abs(error_an));
mu_al=mean(abs(error_al));
mu_qq=mean(abs(error_qq));
mu_rr=mean(abs(error_rr));
mean(time_monte(end,:));



std_an=std((error_an));
std_al=std((error_al));
std_qq=std((error_qq));
std_rr=std((error_rr));

%{
time_monte(202:end,:)=[];
sbel1_monte(202:end,:)=[];
sbel2_monte(202:end,:)=[];
sbel3_monte(202:end,:)=[];
%}
%{
mean(std_an')
mean(std_al')
mean(std_qq')
mean(std_rr')
%}

plot(time_monte(51:end-2,1),error1(51:end-2,1));
hold on;
plot(time_monte(51:end-2,1),error2(51:end-2,1),'r--');
xlabel('Time (s)');
ylabel('Error (m/s^{2})');
grid on;
title('Error Tracking');
%ylim([-0.6 0.9])
legend('$$a_{normal}$$','$$a_{lateral}$$','Interpreter','Latex','FontSize', 12,'Location','northeast');
%}
%{
%plot
plot3(sbel1_monte,sbel2_monte,-sbel3_monte);
hold on;
plot3(sbel1_monte(1,1),sbel2_monte(1,1),-sbel3_monte(1,1),'ko','MarkerSize',10);
text(sbel1_monte(1,1),sbel2_monte(1,1),-sbel3_monte(1,1),'Launch');
title('Missile Trajectory');
grid on;
xlabel('X (m)')
ylabel('Y (m)')
zlabel('Z (m)')
%axis([-1e2 1e2 -10e3 0 0 10e3])
%}
