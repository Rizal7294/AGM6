%IACGtest
%addpath('D:\@Kuliah\TA-PRATA\Plants')
clc;
ve=[0 0 1];
target=[0 5 -5]*1e+03;
pm1=[-5 -5 -5]*1e+03;
pm2=[-3 -7 -5]*1e+03;

sim test_IACG.slx
out=ans;
%% 
% 
% plot3(out.simout(:,1),out.simout(:,2),-out.simout(:,3)); hold on;
% plot3(out.simout1(:,1),out.simout1(:,2),-out.simout1(:,3));
% scatter3(target(1),target(2),-target(3),LineWidth=5);
% 
% legend("missile 1","missile 2","target");
% xlabel("North");
% ylabel("East");
% zlabel("-Down");
% 
% figure(2)
% plot3(out.simout2(:,1),out.simout2(:,2),-out.simout2(:,3));

%%
%plot3(out.simout3(:,1),out.simout3(:,2),-out.simout3(:,3)); hold on;
figure(2); hold on;
plot(out.tout,out.simout3(:,1),out.tout,out.simout3(:,2),out.tout,-out.simout3(:,3));