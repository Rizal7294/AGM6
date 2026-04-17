%% AGM6DATA STUFF
% This code target plotx.asc data
% x is the index of the missile which data will be plotted
% the data targeted is in the same place as c++ project output

%%
clear all
close all
clc
format compact
format shortG
%addpath('D:\AAKuliah\TA-PRATA\Plants\AGM6\MATLAB CODE')

%% input index of missile here
m=[1 2 3]; %number of missile to plot, ex. [2 4 5]

%% plotting
%plotting sizes
LWW=2;        %linewidth
fntsize=14;     %%fontsize
n=length(m);    %number of missile to plot
headersize=27;
spac=headersize-2; %spacing

% misc initial
maxx=0;
minn=inf;
cut=5;

normaccRMSE=zeros(n,1);
lattaccRMSE=zeros(n,1);
rollRMSE=zeros(n,1);
%% getting data
for i=1:n
string=sprintf('plot%d.asc', m(i));
data_plot=konversi_data(string,headersize,5);
%konversi_data('name.asc',header-line-length(var definitions), data collumns)

%Get Data
%        ambil_data_variabel(conerted data,row_pos,col_pos,spacing_reps);
time    =ambil_data_variabel(data_plot,1,1,spac);
[test,idx]=min(diff(time));
timecut=time(1:idx-cut);

timee(i)=time(end);
       %=ambil_data_variabel(data_plot,1,2,spac);
       %=ambil_data_variabel(data_plot,1,3,spac);
       %=ambil_data_variabel(data_plot,1,4,spac);
VAEL1   =ambil_data_variabel(data_plot,1,5,spac);

VAEL2   =ambil_data_variabel(data_plot,2,1,spac);
VAEL3   =ambil_data_variabel(data_plot,2,2,spac);
yaw     =ambil_data_variabel(data_plot,2,3,spac);
pitch   =ambil_data_variabel(data_plot,2,4,spac);
roll    =ambil_data_variabel(data_plot,2,5,spac);

        %=ambil_data_variabel(data_plot,3,1,spac);
        %=ambil_data_variabel(data_plot,3,2,spac);
alphax  =ambil_data_variabel(data_plot,3,3,spac);
betax   =ambil_data_variabel(data_plot,3,4,spac);
        %=ambil_data_variabel(data_plot,3,5,spac);

qqx     =ambil_data_variabel(data_plot,4,1,spac);
rrx     =ambil_data_variabel(data_plot,4,2,spac);
SBEL1   =ambil_data_variabel(data_plot,4,3,spac);
SBEL2   =ambil_data_variabel(data_plot,4,4,spac);
SBEL3   =ambil_data_variabel(data_plot,4,5,spac)*(-1);

dvbe     =ambil_data_variabel(data_plot,5,1,spac);
        %=ambil_data_variabel(data_plot,5,2,spac);
psivlx  =ambil_data_variabel(data_plot,5,3,spac);
thevlx  =ambil_data_variabel(data_plot,5,4,spac);
        %=ambil_data_variabel(data_plot,5,5,spac);

        %=ambil_data_variabel(data_plot,6,1,spac);
vmass    =ambil_data_variabel(data_plot,6,2,spac);
thrust   =ambil_data_variabel(data_plot,6,3,spac);
        %=ambil_data_variabel(data_plot,6,4,spac);
        %=ambil_data_variabel(data_plot,6,5,spac);

        %=ambil_data_variabel(data_plot,7,1,spac);
        %=ambil_data_variabel(data_plot,7,2,spac);
        %=ambil_data_variabel(data_plot,7,3,spac);
        %=ambil_data_variabel(data_plot,7,4,spac);
        %=ambil_data_variabel(data_plot,7,5,spac);

        %=ambil_data_variabel(data_plot,8,1,spac);
        %=ambil_data_variabel(data_plot,8,2,spac);
        %=ambil_data_variabel(data_plot,8,3,spac);
        %=ambil_data_variabel(data_plot,8,4,spac);
        %=ambil_data_variabel(data_plot,8,5,spac);

        psipb=ambil_data_variabel(data_plot,9,1,spac);
        thtpb=ambil_data_variabel(data_plot,9,2,spac);
        phipb=ambil_data_variabel(data_plot,9,3,spac);
        %=ambil_data_variabel(data_plot,9,4,spac);
        %=ambil_data_variabel(data_plot,9,5,spac);

        %=ambil_data_variabel(data_plot,10,1,spac);
sigdpy   =ambil_data_variabel(data_plot,10,2,spac);
sigdpz   =ambil_data_variabel(data_plot,10,3,spac);
WBECB1   =ambil_data_variabel(data_plot,10,4,spac);
WBECB2   =ambil_data_variabel(data_plot,10,5,spac);

WBECB3   =ambil_data_variabel(data_plot,11,1,spac);
        %=ambil_data_variabel(data_plot,11,2,spac);
        %=ambil_data_variabel(data_plot,11,3,spac);
        %=ambil_data_variabel(data_plot,11,4,spac);
        %=ambil_data_variabel(data_plot,11,5,spac);

        %=ambil_data_variabel(data_plot,11,1,spac);
        %=ambil_data_variabel(data_plot,11,2,spac);
        %=ambil_data_variabel(data_plot,11,3,spac);
FSPCB1   =ambil_data_variabel(data_plot,12,4,spac);
FSPCB2   =ambil_data_variabel(data_plot,12,5,spac);

FSPCB3   =ambil_data_variabel(data_plot,13,1,spac);

ancomx   =ambil_data_variabel(data_plot,14,3,spac);
alcomx   =ambil_data_variabel(data_plot,14,4,spac);
all      =ambil_data_variabel(data_plot,14,5,spac);
ann      =ambil_data_variabel(data_plot,15,1,spac);

IACG1   =ambil_data_variabel(data_plot,15,4,spac);
IACG2   =ambil_data_variabel(data_plot,15,5,spac);
IACG3   =ambil_data_variabel(data_plot,16,1,spac);
stg     =ambil_data_variabel(data_plot,16,2,spac);
phicomx    =ambil_data_variabel(data_plot,16,4,spac); 
dpcx    =ambil_data_variabel(data_plot,16,5,spac);       
dqcx    =ambil_data_variabel(data_plot,17,1,spac);       
drcx    =ambil_data_variabel(data_plot,17,2,spac);

LESOQ1  =ambil_data_variabel(data_plot,17,4,spac);
LESOQ2  =ambil_data_variabel(data_plot,17,5,spac);

        %=ambil_data_variabel(data_plot,18,1,spac);
LESOR1  =ambil_data_variabel(data_plot,18,2,spac);
LESOR2  =ambil_data_variabel(data_plot,18,3,spac);
        %=ambil_data_variabel(data_plot,18,4,spac);
LESOAQ1  =ambil_data_variabel(data_plot,18,5,spac);
LESOAQ2  =ambil_data_variabel(data_plot,19,1,spac);
        %=ambil_data_variabel(data_plot,19,2,spac);
LESOAR1  =ambil_data_variabel(data_plot,19,3,spac);
LESOAR2  =ambil_data_variabel(data_plot,19,4,spac);

lesou1q  =ambil_data_variabel(data_plot,20,1,spac);
lesou1r  =ambil_data_variabel(data_plot,20,2,spac);

dbt      =ambil_data_variabel(data_plot,22,5,spac);
cmtc     =ambil_data_variabel(data_plot,23,4,spac);
STCEL1     =ambil_data_variabel(data_plot,23,5,spac);
STCEL2     =ambil_data_variabel(data_plot,24,1,spac);
STCEL3     =ambil_data_variabel(data_plot,24,2,spac);

psi_imp     =ambil_data_variabel(data_plot,25,1,spac);
gmm_imp     =ambil_data_variabel(data_plot,25,2,spac);


linstyl="-";
% if mod(i,2)==0
%     linstyl="-.";
% end

if rem(i,3)==1
    linstyl="-";
elseif rem(i,3)==2
    linstyl="-.";
elseif rem(i,3)==0
    linstyl=":";
end

%% varies linestyle per 3 lines plotted
% if floor((i-1)/3)==0
%     linstyl="-";
% elseif floor((i-1)/3)==1
%     linstyl="-.";
% elseif floor((i-1)/3)==2
%     linstyl=":";
% end

%% trajectory
figure(30)
plot3(SBEL2,SBEL1,SBEL3,LineWidth=LWW*1.58,LineStyle=linstyl);hold on;
%text(SBEL2(1),SBEL1(1),SBEL3(1),strcat("Launch",num2str(i)));

% figure(31)
% plot(time,dbt,LineWidth=LWW,LineStyle=linstyl);hold on;
figure(32);
subplot(2,1,1)
plot(time,psivlx-psi_imp,LineWidth=LWW);hold on;
subplot(2,1,2)
plot(time,thevlx-gmm_imp,LineWidth=LWW);hold on;

%%

%%


% figure(4)
% subplot(2,1,1),plot(time,dbt,LineWidth=LWW);hold on;
% subplot(2,1,2),plot(time,stg,LineWidth=LWW);hold on;
dbtt(i)=dbt(end);

% figure(5)
% plot(time,cmtc,LineWidth=LWW);hold on;
% %%plot(time,FSPCB1,LineWidth=LWW)

% figure(6)
% plot(time,vm,LineWidth=LWW);hold on;


figure(8)
subplot(3,1,1)
plot(time,dvbe,LineWidth=LWW);hold on;
subplot(3,1,2)
plot(time,thrust,LineWidth=LWW);hold on;
subplot(3,1,3)
plot(time,vmass-1360+250,LineWidth=LWW);hold on;

figure(9),title("lesoa_err")
subplot(2,1,1);
plot(time,LESOAQ1+FSPCB3,LineWidth=LWW);hold on;
subplot(2,1,2);
plot(time,LESOAR1-FSPCB2,LineWidth=LWW);hold on;
%plot(time,psipb)

figure(10),title("AoA-ss")
subplot(2,1,1)
plot(time,alphax,LineWidth=LWW);hold on;
subplot(2,1,2)
plot(time,betax,LineWidth=LWW);hold on;

figure(11)
f111=subplot(2,1,1),hold on
plot(timecut,-FSPCB3(1:idx-cut),LineWidth=LWW);
plot(timecut,ancomx(1:idx-cut)*9.8,LineWidth=LWW/1.5,LineStyle="-.");
f112=subplot(2,1,2),hold on
plot(timecut,ancomx(1:idx-cut)*9.8+FSPCB3(1:idx-cut),LineWidth=LWW);

log_norm_acc{i}=-FSPCB3(1:idx-cut);
log_norm_acc_ref{i}=ancomx(1:idx-cut)*9.8;
log_timecut{i}=timecut;


figure(12)
f121=subplot(2,1,1);hold on;
plot(timecut,FSPCB2(1:idx-cut),LineWidth=LWW);
plot(timecut,alcomx(1:idx-cut)*9.8,LineWidth=LWW/1.5,LineStyle="-.");
f122=subplot(2,1,2);hold on
plot(timecut,alcomx(1:idx-cut)*9.8-FSPCB2(1:idx-cut),LineWidth=LWW);

%%
change_color=[0.717        0.192        0.172
        [0.231        0.666        0.196].*[1.2 0.8 1.2]
        0.368        0.133        0.588
        0.066        0.443        0.745
        0.866        0.329            0
        0.007         0.47        0.501
        0.913        0.317        0.721];

%gem
% change_color=[0        0.447        0.741
%          0.85        0.325        0.098
%         %0.929        0.694        0.125
%         0.494        0.184        0.556
%         0.466        0.674        0.188
%         0.301        0.745        0.933
%         0.635        0.078        0.184];

figure(i)
norm_acc_fig{2*(i-1)+1}=subplot(2,1,1),hold on
plot(timecut,-FSPCB3(1:idx-cut),LineWidth=LWW,Color=change_color(i,:)*1.2);
plot(timecut,ancomx(1:idx-cut)*9.8,LineWidth=LWW/1.5,LineStyle="-.",Color=change_color(i,:)*0);
legend("Response","Reference");
ylabel({"Normal acceleration","(m/s^2)"},'interpreter',"tex");
xlabel("Time (s)"); grid on; box on


lat_acc_fig{2*(i-1)+2}=subplot(2,1,2),hold on;
plot(timecut,FSPCB2(1:idx-cut),LineWidth=LWW,Color=change_color(i,:)*1.2);
plot(timecut,alcomx(1:idx-cut)*9.8,LineWidth=LWW/1.5,LineStyle="-.",Color=change_color(i,:)*0);
legend("Response","Reference");
ylabel({"Lateral acceleration","(m/s^2)"},'interpreter',"tex");
xlabel("Time (s)"); grid on; box on

%%

figure(13)
%f131=subplot(2,1,1);
plot(time,roll,LineWidth=LWW,LineStyle=linstyl);hold on;
% %plot(time,phicomx,LineWidth=LWW/1.5,LineStyle="--");
% %colororder(f14,"dye");
% f132=subplot(2,1,2);
% plot(time,phicomx-roll,LineWidth=LWW);hold on;
% %colororder(f14,"dye");

figure(14),title("lesoq-qq")
f141=subplot(2,1,1);
plot(time,lesou1q,LineWidth=LWW);hold on;
plot(time,LESOQ1,LineWidth=LWW);
plot(time,qqx/180*pi,LineWidth=LWW,LineStyle=":");

f142=subplot(2,1,2);
plot(time,lesou1r,LineWidth=LWW);hold on;
plot(time,LESOR1,LineWidth=LWW);
plot(time,rrx/180*pi,LineWidth=LWW,LineStyle=":");hold on;

%%
%%

vm=(VAEL1.^2+VAEL2.^2+VAEL3.^2).^0.5;
vm=log(vm);

rollRMSE(i)=sqrt(mean((roll-phicomx).^2));
normaccRMSE(i)=sqrt(mean((ancomx(1:idx-cut)+FSPCB3(1:idx-cut)/9.8).^2));
lattaccRMSE(i)=sqrt(mean((alcomx(1:idx-cut)-FSPCB2(1:idx-cut)/9.8).^2));
impact_angle(i,:)=[psivlx(end) thevlx(end)];
impact_angle_error(i,:)=[psivlx(end)-psi_imp(end) thevlx(end)-gmm_imp(end)];
vmm(i)=vm(end);
distancee(i)=trapz(vm);
target(i,:)=[STCEL1(end) STCEL2(end) STCEL3(end)];

maxx=max(maxx,max(max([SBEL1 SBEL2 SBEL3])));
minn=min(minn,min(min([SBEL1 SBEL2 SBEL3])));


end
%%

normaccRMSE=round(normaccRMSE,3)*9.8;
lattaccRMSE=round(lattaccRMSE,3)*9.8;
rollRMSE=round(rollRMSE,3);
distancee
vmm;
impact_time=round(timee',2);
impact_angle_r=round(impact_angle,2);
impact_angle_er=round(impact_angle_error,2);
Miss_Distance=round(dbtt',2);

RMSEE=table(rollRMSE,normaccRMSE,lattaccRMSE)
tableIACG=table(impact_angle_r,impact_angle_er,Miss_Distance,impact_time)
trange=max(timee)-min(timee)
mindt=min(diff(sort(timee)))
srt_time=sort(timee)
dif_time=diff(srt_time)
%%

%% colorsas
%% figure 30
figure(30)
plot3(target(:,2),target(:,1),-target(:,3),"k",Marker="x",MarkerSize=10,LineWidth=LWW-1,LineStyle="none");
plot3(SBEL2(1),SBEL1(1),SBEL3(1),"k",Marker="square",MarkerSize=10,LineWidth=LWW-1,LineStyle="none");
leg={};
for i=1:n
    leg{i}=[sprintf('Missile %d ',i)];
    %leg{i}=[sprintf('bs= %d s',4*(floor((i-1)/3)))];
    %leg{i}=[sprintf('N= %d',i+1)];
    %leg{i}=[sprintf('K_{angle}= %d',i+1)];
    %leg{i}=[sprintf('K_a= %d ',2*(floor((i-1)/3))+1)];
    %leg{i}=[sprintf('Angle %d ',(floor((i-1)/3))+1)];
    %leg{i}=[sprintf('tss= %ds',5*(2^(floor((i-1)/3))))];
end
leg={"Pole Placement","ADRC 2 Loop","ADRC 1 Loop"}
leg={"PPAC","SLA-LADRC","DLA-LADRC"};
leg{i+1}="Target";
leg{i+2}="Launch";
%legend(leg);
ylabel("North (m)");
xlabel("East (m)");
zlabel("Height (m)");
axis equal;
grid on;
%%fontsize(gca,fntsize,"points");

leg={'$\omega_c=1$','$\omega_c=3$','$\omega_c=5$',"Target","Launch"};

sasd=legend(leg,"interpreter","latex");
fontsize(gca,16,'points'), fontsize(sasd,16,'points')
set(gcf,'Position',[0 0 560 420]*1.58);

colororder(gca,change_color);
%colororder(gca,'dye');

% figure(31)
% %leg={"Pole Placement","ADRC 2 Loop","ADRC 1 Loop"}
% legend(leg);
% grid on;
% %title('Missile Trajectories')
% xlabel({"time(s)"});
% ylabel("R (m)");
%fontsize(gca,fntsize,"points");
% colororder(gca,'dye');

figure(32)
subplot(2,1,1);
xlabel({"time(s)"});
ylabel(sprintf("Heading Error (deg)"));
legend(leg);
grid on
%fontsize(gca,fntsize,"points");
colororder(gca,'dye');

subplot(2,1,2);
xlabel({"time(s)"});
ylabel("Pitch Error (deg)");
legend(leg);
grid on
%fontsize(gca,fntsize,"points");
colororder(gca,'dye');

%%


%% figure 1

%%

% grid on

%%
figure(8)
subplot(3,1,1)
%title("Missile speed");
xlabel({"time(s)","(a)"});
ylabel("Speed (m/s)");
leg={};
for i=1:n
    leg{i}=[sprintf('Missile %d ',i)];
end
legend(leg)
grid on;

subplot(3,1,2)
%title("Missile Thrust");
%subtitle("w/o actuator")
xlabel({"time(s)","(b)"})
ylabel("Thrust (N)");
grid on

subplot(3,1,3)
xlabel({"time(s)","(c)"})
ylabel("Fuel Mass (kg)");
grid on

%%
f11=figure(11);
subplot(2,1,1),
colrp=[0 0.4470 0.7410;
    0 0.4470 0.7410;
    0.8500 0.3250 0.0980;
    0.8500 0.3250 0.0980];
colororder(f111,"dye");
xlabel({"time(s)"});ylabel(sprintf("Normal Acceleration (m/s^2)"))
leg={};
%plot(timecut,ancomx(1:idx-cut)*9.8,"k",LineWidth=LWW/1.5,LineStyle="-.");
for i=1:n
    leg{i}=[sprintf('Missile %d ',i)];
end
leg{i+1}="Reference";
%leg={"Pole Placement","Pole Place Ref","ADRC","ADRC Ref"};
leg={"Pole Placement","Pole Place Ref","ADRC 2L","ADRC 2L Ref","ADRC 1L","ADRC 1L Ref"};
leg={"wcl=1","ref1","wcl=3","ref3","wcl=5","ref5"};
leg={"zacl=0.4","ref0.4","zacl=0.7","ref0.7","zacl=1","ref1"};

%leg={"Pole Placement","ADRC","Reference"};
legend(leg);
grid on

subplot(2,1,2)
colr=[0 0.4470 0.7410;0.8500 0.3250 0.0980];
colororder(f112,"dye");
%title("Missiles Normal Acceleration Error");
xlabel({"time(s)"});ylabel(sprintf("Normal Acceleration Error (m/s^2)"));
leg={"Pole Placement","ADRC 2 Loop","ADRC 1 Loop"};
leg={"wcl=1","wcl=3","wcl=5"};
leg={"zacl=0.4","zacl=0.7","zacl=1"};
legend(leg);
grid on

f12=figure(12);
subplot(2,1,1),
colororder(f121,"dye");
%plot(timecut,alcomx(1:idx-cut)*9.8,"k",LineWidth=LWW/1.5,LineStyle="-.");

xlabel({"time(s)"});ylabel(sprintf("Lateral Acceleration (m/s^2)"));
leg={};
for i=1:n
    leg{i}=[sprintf('Missile %d ',i)];
end
leg{i+1}="Reference";
leg={"Pole Placement","Pole Place Ref","ADRC 2L","ADRC 2L Ref","ADRC 1L","ADRC 1L Ref"};
leg={"wcl=1","ref1","wcl=3","ref3","wcl=5","ref5"};
leg={"zacl=0.4","ref0.4","zacl=0.7","ref0.7","zacl=1","ref1"};
%leg={"Pole Placement","ADRC","Reference"};
legend(leg);
grid on

subplot(2,1,2)
colororder(f122,"dye");
%title("Missiles Lateral Acceleration Error");
xlabel({"time(s)"});ylabel(sprintf("Lateral Acceleration Error (m/s^2)"));
leg={"Pole Placement","ADRC 2 Loop","ADRC 1 Loop"};
leg={"wcl=1","wcl=3","wcl=5"};
leg={"zacl=0.4","zacl=0.7","zacl=1"};
legend(leg);
grid on

%%
for i=1:n
    ax=norm_acc_fig{i};
    
end
%%
f13=figure(13);
%title("Missiles Roll Control");
%subplot(2,1,1);
colororder(gca,change_color);
%plot(time,phicomx,LineWidth=LWW,LineStyle=":",Color='k');
xlabel({"Time(s)"});
ylabel("Roll (deg)");
leg={};
for i=1:n
    leg{i}=[sprintf('Missile %d ',i)];
end
leg{i+1}='Reference';
%leg={"Pole Placement","Pole Place Ref","ADRC 2L","ADRC 2L Ref","ADRC 1L","ADRC 1L Ref"};
leg={"PPAC","SLA-LADRC","DLA-LADRC"};
%leg={'$\omega_c=1$','$\omega_c=3$','$\omega_c=5$'};

%leg={"wcl=1","wcl=3","wcl=5","Reference"};
%leg={"zacl=0.4","zacl=0.7","zacl=1","Reference"};
% leg={'$\omega_c=1$','$\omega_c=3$','$\omega_c=5$'};
sasd=legend(leg,"interpreter","latex");
% fontsize(sasd,12,'points')
grid on



%%

%%
maxl=0
for i=1:n
 maxl=max(maxl,length(log_norm_acc{i}));
end

for i=1:n
    if length(log_norm_acc{i})<=maxl
        log_norm_acc{i}=[log_norm_acc{i};nan(maxl - length(log_norm_acc{i}),1)];
        log_norm_acc_ref{i}=[log_norm_acc_ref{i};nan(maxl - length(log_norm_acc_ref{i}),1)];
    end
end


Pole_Placement=log_norm_acc{1};
ADRC_2Loop=log_norm_acc{2};
ADRC_1Loop=log_norm_acc{3};
norm_acc_resp=table(Pole_Placement,ADRC_2Loop,ADRC_1Loop);
Normal_Acc = table2timetable(norm_acc_resp,'SampleRate',10);

Pole_Placement=log_norm_acc_ref{1};
ADRC_2Loop=log_norm_acc_ref{2};
ADRC_1Loop=log_norm_acc_ref{3};
Time=log_timecut{1};
norm_acc_ref=table(Pole_Placement,ADRC_2Loop,ADRC_1Loop);
Normal_Acc_Ref = table2timetable(norm_acc_ref,'SampleRate',10);

%
%log_Pole_Placement=[log_Pole_Placement(1:end);nan*ones(480-lenght(log_Pole_Placement),1);
ADRC_1Loop=nan(100,1);
dumtable=timetable(ADRC_1Loop,'SampleRate',20);
%TT = table2timetable(norm_acc_resp,'RowTimes',Time(1:400))

% %%
% figure;
% %s=stackedplot(Normal_Acc,Normal_Acc_Ref);
% s=stackedplot(Normal_Acc,Normal_Acc_Ref,LegendVisible='off',Grid="on");
% colororder(gca,'dye');
% change_color=[0.717        0.192        0.172
%         0.231        0.666        0.196
%         0.368        0.133        0.588
%         0.066        0.443        0.745
%         0.866        0.329            0
%         0.007         0.47        0.501
%         0.913        0.317        0.721];
% for i=1:n
%     s.LineProperties(i).LineStyle = ["-","-."];
%     s.LineProperties(i).Color = [change_color(i,:)*0.7;change_color(i,:)*1.2];
%     s.LineProperties(i).LineWidth = 1.75;
%     s.AxesProperties(i).LegendVisible='off';
%      if i==1
%          s.AxesProperties(i).LegendVisible='on';
%          s.AxesProperties(i).LegendLocation='northwest';
%          s.AxesProperties(i).LegendLabels = ["Response","Reference"];
%      end    
%     %s.AxesProperties(i).LegendLabels = ["Response","Reference"];
% end
% %%
% %fontsize(s,10,"points");
% set(s, 'DisplayLabels',[{"Pole Placement\newline        (m/s^2)"},"ADRC 2Loop\newline      (m/s^2)","ADRC 1Loop\newline     (m/s^2)"]);
% %
% ax = findobj(s.NodeChildren, 'Type','Axes');
% drawnow
% %%
% for K = ax.'
%     K.YLabel.Interpreter = 'tex';
% end
% drawnow
% %%
% set([ax.YLabel],'Rotation',90,'HorizontalAlignment', 'Center', 'VerticalAlignment', 'bottom');
% %
% drawnow
% 
% %HorizontalAlignment
%  %s.LegendLabels = ["Label 1","Label 2"]
%%
% 
% figure,plot(rand(100))
% colororder(gca,'dye');
% colororder(gca)