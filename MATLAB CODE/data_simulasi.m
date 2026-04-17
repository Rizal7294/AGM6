clc;
clear;

data_plot1=konversi_data('plot1.asc',27,5);


t=ambil_data_variabel(data_plot1,1,1,25);
X=ambil_data_variabel(data_plot1,4,1,25);
Y=ambil_data_variabel(data_plot1,4,2,25);
Z=ambil_data_variabel(data_plot1,4,3,25);
dbt=ambil_data_variabel(data_plot1,18,1,25);
ancomx=ambil_data_variabel(data_plot1,12,2,25);
alcomx=ambil_data_variabel(data_plot1,12,3,25);
fspb2=ambil_data_variabel(data_plot1,5,3,25);
fspb3=ambil_data_variabel(data_plot1,5,4,25);
fspcb2=ambil_data_variabel(data_plot1,13,3,25);
fspcb3=ambil_data_variabel(data_plot1,13,4,25);
wbeb2=ambil_data_variabel(data_plot1,4,2,25);
wbeb3=ambil_data_variabel(data_plot1,4,3,25);
wbecb2=ambil_data_variabel(data_plot1,12,3,25);
wbecb3=ambil_data_variabel(data_plot1,12,4,25);
dvbe=ambil_data_variabel(data_plot1,5,5,25);

gain1n=ambil_data_variabel(data_plot1,21,3,25);
gain2n=ambil_data_variabel(data_plot1,21,4,25);
gain1l=ambil_data_variabel(data_plot1,21,5,25);
gain2l=ambil_data_variabel(data_plot1,22,1,25);
time=ambil_data_variabel(data_plot1,1,1,25);

xnhat1=ambil_data_variabel(data_plot1,25,2,25);
xlhat1=ambil_data_variabel(data_plot1,25,4,25);

xnhat2=ambil_data_variabel(data_plot1,25,3,25);
xlhat2=ambil_data_variabel(data_plot1,25,5,25);

fspb3_monte=ambil_data_monte(fspb3,2);
time_monte=ambil_data_monte(time,2);
n=length_data(time_monte,2);


error1=-xnhat2+fspb3;
error2=(-fspcb3)+fspb3;

%plot3(sbel1,sbel2,-sbel3);
%hold on;
%plot3(sael1,sael2,-sael3);

error3=xlhat2-fspb2;
error4=(fspcb2)-fspb2;

error5=xnhat1-wbeb2;
error6=(wbecb2)-wbeb2;

error7=xlhat1-wbeb3;
error8=(wbecb3)-wbeb3;

sqrt(mean(error1.^2))
sqrt(mean(error2.^2))

sqrt(mean(error3.^2))
sqrt(mean(error4.^2))

sqrt(mean(error5.^2))
sqrt(mean(error6.^2))

sqrt(mean(error7.^2))
sqrt(mean(error8.^2))
%plot(t,ancomx);
%{
hold on
plot(t,Y);
hold on
plot(t,Z);
%}
plot(time,fspcb3);
hold on;
plot(time,fspb3);
grid on;
%{
time_plot1=ambil_data_variabel(data_plot1,1,1,17);
p11=ambil_data_variabel(data_plot1,20,5,21);
p12=ambil_data_variabel(data_plot1,21,1,21);
p22=ambil_data_variabel(data_plot1,21,3,21);
k11=ambil_data_variabel(data_plot1,21,4,21);
k12=ambil_data_variabel(data_plot1,21,5,21);
%plot3(SBEL1_plot1,SBEL2_plot1,-SBEL3_plot1);
%grid on;
%}
