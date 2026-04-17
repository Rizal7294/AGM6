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
addpath('D:\AAKuliah\TA-PRATA\Plants\AGM6\MATLAB CODE')

%% input index of missile here
m=[1 2 3 4 5]; %number of missile to plot, ex. [2 4 5]

%% plotting
%plotting sizes
LWW=2.5;        %linewidth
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
Ts=0.1;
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

dpx      =ambil_data_variabel(data_plot,21,3,spac);
dqx      =ambil_data_variabel(data_plot,21,4,spac);
drx      =ambil_data_variabel(data_plot,21,5,spac);

fins = [-1 1 -1;-1 1 1;1 1 -1;1 1 1]*[dpx';dqx';drx'];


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

% if rem(i,2)==1
%     linstyl="-";
% elseif rem(i,2)==0
%     linstyl="-.";
% end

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
change_color=  [0.717        0.192        0.172
                0.231        0.666        0.196
                0.368        0.133        0.588
                0.066        0.443        0.745
                0.566        0.529            0
                0.007         0.47        0.501
                0.913        0.317        0.721
                0.8 0.8 0.8];

change_color=  [0.566        0.529            0
                0.566        0.529            0
                0.566        0.529            0
                0.066        0.443        0.745
                0.566        0.529            0
                0.007         0.47        0.501
                0.913        0.317        0.721
                0.8 0.8 0.8];

plot3(SBEL2,SBEL1,SBEL3,LineWidth=LWW-0.75,LineStyle=linstyl,Color=change_color(i,:));hold on;
%text(SBEL2(1),SBEL1(1),SBEL3(1),strcat("L",num2str(i)));
view(-52.968, 79.2)

% figure(31)
% plot(time,dbt,LineWidth=LWW,LineStyle=linstyl);hold on;
figure(32);
subplot(2,1,1)
plot(time,psivlx-psi_imp,LineWidth=LWW);hold on;
subplot(2,1,2)
plot(time,thevlx-gmm_imp,LineWidth=LWW);hold on;

figure(32+i);
title("Fin Rates")
subplot(4,1,1)
plot(time(1:end),(fins(1,:)),LineWidth=LWW);hold on;
subplot(4,1,2)
plot(time(1:end),(fins(2,:)),LineWidth=LWW);hold on;
subplot(4,1,3)
plot(time(1:end),(fins(3,:)),LineWidth=LWW);hold on;
subplot(4,1,4)
plot(time(1:end),(fins(4,:)),LineWidth=LWW);hold on;

%%
% figure(33);
% f33=subplot(4,1,1);
% plot(time,dbt,LineWidth=LWW,LineStyle=linstyl);hold on;
% f34=subplot(4,1,2);
% plot(time,dvbe,LineWidth=LWW,LineStyle=linstyl);hold on;
% f35=subplot(4,1,3);
% plot(time,cmtc,LineWidth=LWW,LineStyle=linstyl);hold on;
% f36=subplot(4,1,4);
% plot(time,thrust,LineWidth=LWW,LineStyle=linstyl);hold on;
% 
% %%
% figure(37)
% subplot(3,1,1),plot(time,roll,LineWidth=LWW);hold on;
% %title("Missiles Roll Angle");
% subplot(3,1,2),plot(time,pitch,LineWidth=LWW);hold on;
% %title("Missiles Pitch Angle");
% subplot(3,1,3),plot(time,yaw,LineWidth=LWW);hold on;
% %title("Missiles Yaw Angle");
% 
% figure(38)
% subplot(3,1,1),plot(time,FSPCB1/9.8,LineWidth=LWW);hold on;
% subplot(3,1,2),plot(time,-FSPCB3/9.8,LineWidth=LWW);hold on;
% subplot(3,1,3),plot(time,FSPCB2/9.8,LineWidth=LWW);hold on;

%%
% figure(1)
% posone1=[0.15 0.43 0.775 0.52];
% posone2=[0.15 0.08 0.775 0.25];
% posone1c=[0.15 0.38 0.35 0.01];
% posone2c=[0.15 0.02 0.25 0.01];
% 
% fone1c=subplot('Position',posone1c);fone1c.Visible="off";text(0,0,"(a) Trajectory 3D");
% fone2c=subplot('Position',posone2c);fone2c.Visible="off";text(0,0,"(b) Distance to Target");
% 
% fone1=subplot('Position',posone1);
% linecolor=[0.1 0.1 1]*i/n;
% %,Color=linecolor
% plot3(SBEL2,SBEL1,SBEL3,LineWidth=LWW);hold on;
% text(SBEL2(1),SBEL1(1),SBEL3(1),strcat("L",num2str(i)))
% fone2=subplot('Position',posone2);
% plot(time,dbt,LineWidth=LWW);hold on;

% figure(1)
% 
% 
% subplot(2,1,2),
% 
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




figure(i)
norm_acc_fig{2*(i-1)+1}=subplot(3,1,1),hold on
plot(timecut,-FSPCB3(1:idx-cut),LineWidth=LWW,Color=change_color(i,:));
plot(timecut,ancomx(1:idx-cut)*9.8,LineWidth=LWW/1.5,LineStyle="-.",Color=min([1 1 1],change_color(i,:)*0));
legend("Response","Reference");
ylabel({"Normal acceleration","(m/s^2)"},'interpreter',"tex");
xlabel("Time (s)"); grid on; box on


lat_acc_fig{2*(i-1)+2}=subplot(3,1,2),hold on;
plot(timecut,FSPCB2(1:idx-cut),LineWidth=LWW,Color=change_color(i,:));
plot(timecut,alcomx(1:idx-cut)*9.8,LineWidth=LWW/1.5,LineStyle="-.",Color=min([1 1 1],change_color(i,:)*0));
legend("Response","Reference");
ylabel({"Lateral acceleration","(m/s^2)"},'interpreter',"tex");
xlabel("Time (s)"); grid on; box on

fin_con_fig{2*(i-1)+2}=subplot(3,1,3),hold on;
fincut=fins(:,1:idx-cut);
%plot(timecut(1:end-1),diff(fincut(1,:),1,2),LineWidth=LWW/2,Color=change_color(i,:)*0.7);

fincut_maxabs=max(abs(diff(fincut,1,2)));
plot(timecut(1:end-1),fincut_maxabs,LineStyle="-",LineWidth=LWW,Color=change_color(i,:));
ylabel({"Max Absolute Fin Rate","(deg/s)"},'interpreter',"tex");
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

% %%
% f15=figure(15);
% pos151=[0.1 0.62 0.35 0.35];
% pos152=[0.55 0.62 0.35 0.35];
% pos153=[0.1 0.12 0.35 0.35];
% pos154=[0.55 0.12 0.35 0.35];
% 
% pos151c=[0.1 0.54 0.35 0.01];
% pos152c=[0.55 0.54 0.35 0.01];
% pos153c=[0.1 0.04 0.35 0.01];
% pos154c=[0.55 0.04 0.35 0.01];
% 
% f151c=subplot('Position',pos151c);f151c.Visible="off";text(0,0,"(a) Normal Acc");
% f152c=subplot('Position',pos152c);f152c.Visible="off";text(0,0,"(b) Lateral Acc");
% f153c=subplot('Position',pos153c);f153c.Visible="off";text(0,0,"(c) Normal Acc Error");
% f154c=subplot('Position',pos154c);f154c.Visible="off";text(0,0,"(d) Lateral Acc Error");
% 
% f151=subplot('Position',pos151);
% plot(time,-FSPCB3/9.8,LineWidth=LWW);hold on;
% plot(time,LESOAQ1/9.8,LineWidth=LWW,LineStyle="-.");hold on;
% f152=subplot('Position',pos152);
% plot(time,FSPCB2/9.8,LineWidth=LWW);hold on;
% plot(time,LESOAR1/9.8,LineWidth=LWW,LineStyle="-.");hold on;
% f153=subplot('Position',pos153);
% plot(time,ancomx+FSPCB3/9.8,LineWidth=LWW);hold on;
% f154=subplot('Position',pos154);
% plot(time,alcomx-FSPCB2/9.8,LineWidth=LWW);hold on;
% 
% 
% 
% %%
% figure(16),hold on
% plot(time,dqcx,LineWidth=LWW)
% plot(time,drcx,LineWidth=LWW)
% 
% 
% %%
% 
% figure(18)
% subplot(1,2,1),
% plot3(SBEL2,SBEL1,SBEL3,LineWidth=LWW);hold on;
% text(SBEL2(1),SBEL1(1),SBEL3(1),strcat("L",num2str(i)))
% subplot(1,2,2),
% plot3(SBEL2,SBEL1,SBEL3,LineWidth=LWW);hold on;
% text(SBEL2(1),SBEL1(1),SBEL3(1),strcat("L",num2str(i)))
% %%
% figure(19)
% pos1=[0.1 0.6 0.5 0.4];
% pos2=[0.1 0.125 0.4 0.3];
% pos3=[0.775 0.15 0.2 0.8];
% 
% posc1=[0.1 0.5 0.5 0.1];
% posc2=[0.1 0.05 0.4 0.05];
% posc3=[0.73 0.05 0.2 0.05];
% 
% f191c=subplot('Position',posc1);f191c.Visible="off";text(0,0,"(a) Trajectory in 3D");
% f192c=subplot('Position',posc2);f192c.Visible="off";text(0,0,"(b) Trajectory in XZ Plane");
% f193c=subplot('Position',posc3);f193c.Visible="off";text(0,0,"(b) Trajectory in XY Plane");
% 
% 
% f191=subplot('Position',pos1);
% plot3(SBEL2,SBEL1,SBEL3,LineWidth=LWW);hold on;
% text(SBEL2(1),SBEL1(1),SBEL3(1),strcat("L",num2str(i)))
% 
% f192=subplot('Position',pos2);
% plot3(SBEL2,SBEL1,SBEL3,LineWidth=LWW);hold on;
% text(SBEL2(1),SBEL1(1),SBEL3(1),strcat("L",num2str(i)))
% 
% f193=subplot('Position',pos3);
% plot3(SBEL2,SBEL1,SBEL3,LineWidth=LWW);hold on;
% text(SBEL2(1),SBEL1(1),SBEL3(1),strcat("L",num2str(i)))
% %%
% 
% f20=figure(20);
% plot3(SBEL2,SBEL1,SBEL3,LineWidth=LWW,LineStyle=linstyl);hold on;
% text(SBEL2(1),SBEL1(1),SBEL3(1),strcat("L",num2str(i)))
% f21=figure(21);
% plot3(SBEL2,SBEL1,SBEL3,LineWidth=LWW,LineStyle=linstyl);hold on;
% text(SBEL2(1),SBEL1(1),SBEL3(1),strcat("L",num2str(i)))

% f22=figure(22);
% plot(time,psivlx-psi_imp,LineWidth=LWW,LineStyle=linstyl);hold on;
% f23=figure(23);
% plot(time,thevlx-gmm_imp,LineWidth=LWW,LineStyle=linstyl);hold on;
% 
% % figure(21)
% % subplot(2,1,1)
% % plot(time,psivlx-psi_imp,LineWidth=LWW);hold on;
% % subplot(2,1,2)
% % plot(time,thevlx-gmm_imp,LineWidth=LWW);hold on;
%%

vm=(VAEL1.^2+VAEL2.^2+VAEL3.^2).^0.5;
vm=log(vm);

rollRMSE(i)=sqrt(mean((roll-phicomx).^2));
normaccRMSE(i)=sqrt(mean((ancomx(1:idx-cut)+FSPCB3(1:idx-cut)/9.8).^2));
lattaccRMSE(i)=sqrt(mean((alcomx(1:idx-cut)-FSPCB2(1:idx-cut)/9.8).^2));
fincut=fins(:,1:idx-cut);
findefabs(i)=sum(sum(abs(diff(fincut,1,2))))*Ts;
finratemax(i)=max(max(abs(diff(fincut,1,2))))/Ts;

impact_angle(i,:)=[psivlx(end) thevlx(end)];
impact_angle_error(i,:)=[psivlx(end)-psi_imp(end) thevlx(end)-gmm_imp(end)];
vmm(i)=vm(end);
distancee(i)=trapz(vm);
target(i,:)=[STCEL1(end) STCEL2(end) STCEL3(end)];

maxx=max(maxx,max(max([SBEL1 SBEL2 SBEL3])));
minn=min(minn,min(min([SBEL1 SBEL2 SBEL3])));

%%
% figure()
% subplot(2,1,1),
% plot(time,WBECB2-LESOQ1,LineWidth=LWW);hold on;
% 
% subplot(2,1,2),
% plot(time,-FSPCB3,LineWidth=LWW);hold on;
% plot(time,LESOAQ1,LineWidth=LWW);hold on;
%figure(13)
%plot(time,sigdpz,time,sigdpy,LineWidth=LWW);hold on;
% figure(13)
% plot(time,WBECB2-LESOQ1,time,WBECB3-LESOR1,LineWidth=LWW);hold on;
% 
% figure(14)
% plot(time,LESOQ2,time,LESOR2,LineWidth=LWW);hold on;
% 
% figure(15)
% plot(time,IACG2,time,IACG3,LineWidth=LWW);hold on;
end
%% RMSE and STUFF

normaccRMSE=round(normaccRMSE(:),3)*9.8;
lattaccRMSE=round(lattaccRMSE(:),3)*9.8;
rollRMSE=round(rollRMSE(:),3);
FinsABSRateSum=round(findefabs(:),3)/4;
FinRateMaxABS_degps = round(finratemax(:),3);
distancee
vmm;
impact_time=round(timee',2);
impact_angle_r=round(impact_angle,2);
impact_angle_er=round(impact_angle_error,2);
Miss_Distance=round(dbtt',2);

RMSEE=table(rollRMSE,normaccRMSE,lattaccRMSE,FinsABSRateSum,FinRateMaxABS_degps)
tableIACG=table(impact_angle_r,impact_angle_er,Miss_Distance,impact_time)
trange=max(timee)-min(timee)
mindt=min(diff(sort(timee)))
srt_time=sort(timee)
dif_time=diff(srt_time)
%%

%% colorsas
%% figure 30
figure(30)
plot3(target(:,2),target(:,1),-target(:,3),"k",Marker="square",MarkerSize=10,LineWidth=LWW-1,LineStyle="none");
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
leg={};
%leg={"Pole Placement","ADRC 2 Loop","ADRC 1 Loop"}


%leg={"Missile A","Missile B","Missile C","Missile D","Missile E (proposed)",}
leg={'$\omega_c=2$','$\omega_c=3$ + noise','$\omega_c=4$'};

i=length(leg);
leg{i+1}="Target";
legend(leg,"interpreter","latex");
ylabel("North (m)");
xlabel("East (m)");
zlabel("Height (m)");
axis equal
grid on;
%%fontsize(gca,fntsize,"points");

colororder(gca,'dye');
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
% figure(33)
% %title("Missiles Distance to target, R");
% xlabel({"time(s)"});
% ylabel("R (m)");
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
%     %leg{i}=[sprintf('bs =%d s',4*(floor((i-1)/3)))];
% end
% legend(leg);
% grid on
% colororder(gca,'dye');
% 
% figure(34)
% xlabel({"time(s)"});
% ylabel(sprintf("Speed (m/s)"));
% legend(leg);
% grid on
% colororder(gca,'dye');
% 
% figure(35)
% xlabel({"time(s)"});
% ylabel(sprintf("CMTC Command (m/s^2)"));
% legend(leg);
% grid on
% colororder(gca,'dye');
% 
% figure(36)
% xlabel({"time(s)"});
% ylabel("Thrust (N)");
% legend(leg);
% grid on
% colororder(gca,'dye');
% 
% %fontsize([f33 f34 f35 f36],fntsize,"points")
% 
% figure(37)
% subplot(3,1,1),ylabel("Roll Angle (deg)");xlabel({"time(s)"});grid on
% subplot(3,1,2),ylabel("Pitch Angle (deg)");xlabel({"time(s)"});grid on
% subplot(3,1,3),ylabel("Yaw Angle (deg)");xlabel({"time(s)"});grid on
% 
% figure(38)
% subplot(3,1,1),ylabel("Longitudinal Acc (g's)");xlabel({"time(s)"});grid on
% subplot(3,1,2),ylabel(("Normal Acc (g's)"));xlabel({"time(s)"});grid on
% subplot(3,1,3),ylabel(("Lateral Acc (g's)"));xlabel({"time(s)"});grid on


%% figure 1
% figure(1)
% subplot('Position',posone1);
% plot3(target(:,2),target(:,1),-target(:,3),"k",Marker="square",MarkerSize=10,LineWidth=LWW,LineStyle="none");
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% leg{i+1}="Target";
% legend(leg);
% ylabel("North (m)");
% xlabel("East (m)");
% zlabel("Height (m)");
% axis equal
% grid on;
% 
% subplot('Position',posone2);
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% legend(leg);
% grid on;
% %title('Missile Trajectories')
% xlabel({"time(s)"});
% ylabel("R (m)");
% 
% %fontsize([fone1 fone2 fone1c fone2c],fntsize,"points");
% %fontsize([fone1 fone2],fntsize-2,"points");
% 
% 
% %% 
% figure(4)
% subplot(2,1,1),
% %title("Missiles distance to target, R");
% xlabel("time(s)");
% ylabel("Distance to target (m)");
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% legend(leg)
% grid on
% 
% subplot(2,1,2),
% %title("Missiles distance to target,Stg");
% xlabel("time(s)");
% ylabel("Distance to target (m)");leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% legend(leg)
% grid on
%%
% figure(5)
% title("Missile CMTC acceleration command");
% xlabel("time(s)");
% ylabel("m/s^2");
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% legend(leg)
% grid on

%%
figure(9)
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
% figure(9)
% title("Missile Yaw (in deg)");
% xlabel("time(s)");
% ylabel("velocity (x10 m/s)");
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% legend(leg)
% 
% figure(10)
% title("Missile Pitch (in deg)");
% xlabel("time(s)");
% ylabel("velocity (x10 m/s)");
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% legend(leg)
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
leg={"Missile A","Missile B","Missile C","Missile D","Missile E (proposed)",}
leg{i+1}='Reference';
%leg={"Pole Placement","Pole Place Ref","ADRC 2L","ADRC 2L Ref","ADRC 1L","ADRC 1L Ref"};
%leg={"Pole Placement","ADRC2L","ADRC1L"};
%leg={'$\omega_c=1$','$\omega_c=3$','$\omega_c=5$'};

%leg={"wcl=1","wcl=3","wcl=5","Reference"};
%leg={"zacl=0.4","zacl=0.7","zacl=1","Reference"};
sasd=legend(leg,"interpreter","latex");
fontsize(sasd,12,'points')
grid on

% subplot(2,1,2);
% colororder(f132,"dye");
% xlabel({"time(s)"});
% ylabel("Roll Error (deg)");
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% leg={"Pole Placement","ADRC2L","ADRC1L"};
% leg={"wcl=1","wcl=3","wcl=5"}
% leg={"zacl=0.4","zacl=0.7","zacl=1"};
% legend(leg);
% grid on;
% 
% %fontsize([f11 f12 f13],fntsize,"points");

%%


% %%
% figure(15)
% %title("Missiles Distance to target, R");
% subplot('Position',pos151);hold on
% plot(time,ancomx,LineWidth=LWW,LineStyle=":",Color='k');
% xlabel("time(s)");ylabel("Normal Acc (g's)");
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% leg{i+1}="Reference";
% legend(leg);
% grid on
% 
% subplot('Position',pos152);hold on
% plot(time,alcomx,LineWidth=LWW,LineStyle=":",Color='k');
% xlabel("time(s)");ylabel("Lateral Acc (g's)");
% legend(leg);
% grid on
% 
% subplot('Position',pos153);
% xlabel({"time(s)"});
% ylabel(sprintf("Normal Acc Error(g's)"));
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% legend(leg);
% grid on
% 
% subplot('Position',pos154);
% xlabel({"time(s)"});
% ylabel("Lateral Acc Error (g's)");
% legend(leg);
% grid on
% 
% %fontsize([f151c f152c f153c f154c],fntsize,"points")
% %fontsize([f151 f152 f153 f154],fntsize-2,"points")
% 
% 
% %%
% figure(18); 
% subplot(1,2,1),hold on;
% plot3(target(:,2),target(:,1),-target(:,3),"k",Marker="square",MarkerSize=10,LineWidth=LWW,LineStyle="none");
% grid on;
% %title('Missile Trajectories')
% subtitle("YZ plane")
% ylabel("North (m)");
% xlabel("East (m)");
% zlabel("Height (m)");
% axis equal
% view(90,0)
% 
% 
% subplot(1,2,2),hold on;
% plot3(target(:,2),target(:,1),-target(:,3),"k",Marker="square",MarkerSize=10,LineWidth=LWW,LineStyle="none");
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% leg{i+1}="Target";
% legend(leg);
% grid on;
% %title('Missile Trajectories')
% subtitle("XY plane")
% ylabel("North (m)");
% xlabel("East (m)");
% zlabel("Height (m)");
% axis equal
% view(0,90)
% 
% %%
% figure(19)
% 
% %%
% figure(19)
% f191=subplot('Position',pos1);hold on;
% plot3(target(:,2),target(:,1),-target(:,3),"k",Marker="square",MarkerSize=10,LineWidth=LWW,LineStyle="none");
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% leg{i+1}="Target";
% legend(leg);
% grid on;
% %subtitle('(a) 3D')
% ylabel("North (m)");
% xlabel("East (m)");
% zlabel("Height (m)");
% 
% f192=subplot('Position',pos2);hold on;
% plot3(target(:,2),target(:,1),-target(:,3),"k",Marker="square",MarkerSize=10,LineWidth=LWW,LineStyle="none");
% grid on;
% %title('Missile Trajectories')
% %subtitle("(b) YZ plane")
% ylabel("North (m)");
% xlabel("East (m)");
% zlabel("Height (m)");
% axis equal
% view(90,0)
% 
% 
% f193=subplot('Position',pos3);hold on;
% plot3(target(:,2),target(:,1),-target(:,3),"k",Marker="square",MarkerSize=10,LineWidth=LWW,LineStyle="none");
% leg={};
% grid on;
% %title('Missile Trajectories')
% %subtitle("(c) XY plane")
% ylabel("North (m)");
% xlabel("East (m)");
% zlabel("Height (m)");
% view(0,90)
% 
% % box(f191,"on");
% % f191.XColor="blue";
% % f191.YColor="blue";
% % f191.ZColor="blue";
% %fontsize([f191c f192c f193c],fntsize,"points")
% %fontsize([f191 f192 f193],fntsize-2,"points")
% 
% %%
% figure(20)
% leg={};
% for i=1:n
%     leg{i}=[sprintf('Missile %d ',i)];
% end
% leg{i+1}="Target";
% hold on
% plot3(target(:,2),target(:,1),-target(:,3),"k",Marker="square",MarkerSize=10,LineWidth=LWW,LineStyle="none");
% ylabel("North (m)");
% xlabel({"East (m)"});
% zlabel("Height (m)");
% view(0,90);
% legend(leg);
% grid on
% colororder(gca,'dye');


% figure(21);hold on
% plot3(target(:,2),target(:,1),-target(:,3),"k",Marker="square",MarkerSize=10,LineWidth=LWW,LineStyle="none");
% ylabel({"North (m)"});
% xlabel("East (m)");
% zlabel("Height (m)");
% view(90,0);
% legend(leg);
% grid on
% colororder(gca,'dye');


% figure(22);
% xlabel({"time(s)"});
% ylabel(sprintf("Heading Error (deg)"));
% legend(leg);
% grid on
% colororder(gca,'dye');
% 
% figure(23);
% xlabel({"time(s)"});
% ylabel("Pitch Error (deg)");
% legend(leg);
% grid on
% colororder(gca,'dye');

%%fontsize([f20 f21 f22 f23],fntsize,"points")
% 
% %figure()
% %plot3(IACG1,IACG2,IACG3)
% figure(); hold on;
% plot(time,IACG1,time,IACG2,time,IACG3);
% legend("IACG N","IACG E","IACG D")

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

%% Fin deflections
% Get screen size
screenSize = get(0, 'ScreenSize'); % [left bottom width height]
screenW = screenSize(3);
screenH = screenSize(4);

% Use figure 1 as reference
figure(1);
pos1 = get(gcf, 'Position');

% Grid size: 2 rows x 3 columns
cols = 4;
rows = 2;

w = pos1(3);
h = pos1(4);

w = screenW/cols;
h = screenH/rows;

totalW = cols * w;
totalH = rows * h;

% Center the grid
marginX = (screenW - totalW) / 2;
marginY = (screenH - totalH) / 2;

% Position figures
for i = length(m):-1:1
    figure(32+i);
    
    % Compute row & column index
    col = mod(i-1, cols);           % 0,1,2
    row = floor((i-1)/cols);        % 0 (top), 1 (bottom)
    
    % Flip row so figure 1 starts at top row
    row = (rows - 1) - row;
    
    % Compute position
    x = marginX + col * w;
    y = marginY + row * h;
    
    set(gcf, 'Position', [x, y, w, h]);
end

%% Normal accels
% Get screen size
screenSize = get(0, 'ScreenSize'); % [left bottom width height]
screenW = screenSize(3);
screenH = screenSize(4);

% Use figure 1 as reference
figure(1);
pos1 = get(gcf, 'Position');

% Grid size: 2 rows x 3 columns
cols = 4;
rows = 2;

w = pos1(3);
h = pos1(4);

w = screenW/cols;
h = screenH/rows;

totalW = cols * w;
totalH = rows * h;

% Center the grid
marginX = (screenW - totalW) / 2;
marginY = (screenH - totalH) / 2;

% Position figures
for i = length(m):-1:1
    figure(i);

    % Compute row & column index
    col = mod(i-1, cols);           % 0,1,2
    row = floor((i-1)/cols);        % 0 (top), 1 (bottom)

    % Flip row so figure 1 starts at top row
    row = (rows - 1) - row;

    % Compute position
    x = marginX + col * w*0.9;
    y = marginY + row * h*0.9;

    set(gcf, 'Position', [x, y, w, h]);
end
