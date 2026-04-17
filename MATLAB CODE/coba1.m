clc;
clear;

%Konversi data
data_plot1=konversi_data('plot1.asc',27,5);

%Ambil Data Waktu
time=ambil_data_variabel(data_plot1,1,1,25);
time_monte=ambil_data_monte(time,50,241);
n=length_data(time_monte,50);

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

time_monte(1:241,1)=