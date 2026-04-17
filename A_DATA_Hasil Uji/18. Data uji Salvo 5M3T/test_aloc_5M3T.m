%calculate initial estimation of IACG trajectory 
clc
close all
clear all

%missile initial condition
VM = [293 0 0;293 0 0;293 0 0;293 0 0;293 0 0]';
PM = [0 -2000 -10000;0 -1000 -10000;0 0 -10000;0 1000 -10000;0 2000 -10000]';

%target position and desired impact vector
PT = [19000 -1000 0;21000 1000 0;23000 0 0]';
VE=[1 1 2.45;1 -1 2.45;1 0 1.73]';
prt=[1 1 1]; %target priority

costbias=[1 1 1;
          1 1 1;
          0.1 1 1;
          1 1 1;
          1 1 0.1;]';

N=4;
Kangle=2;

h = 0.01;
stg = 0;
lpm=size(PM,2);
lpt=size(PT,2);
mm=1;

for m=1:lpm
    for t=1:lpt
    i=1;
    VM2=VM(:,m);
    PT2=PT(:,t);
    PM2=PM(:,m);
    VE2=VE(:,t);

    stg=0;
    missilepos=[];
    while (norm(PT2 - PM2) > 1000)                
        A_IACG = IACG_main(VM2,PT2,PM2,VE2,N,Kangle);
        VM2 = VM2 + A_IACG*h;
        PM2 = PM2 + VM2*h;
        missilepos(i,:)=PM2;
        
        stg = stg + norm(VM2)*h;
        i=i+1;
    end
    missilepos(i,:)=PT2;
    %figure(1)
    %plot3(missilepos(:,2),missilepos(:,1),-missilepos(:,3),'--'); hold on
    
    stggg(m,t)=stg;
    stgg(mm)=stg/prt(t)*costbias(mm); %cost function
    savepos{mm}=missilepos;
    mm=mm+1; 
    end
end


%% linprog
% constraint
% equalities for missile
for mm=1:lpm
    vv=ones(1,lpt);
    Aeq(mm,:)=zeros(1,lpt*lpm);
    Aeq(mm,lpt*(mm-1)+1:lpt*(mm-1)+1+lpt-1)=vv;
end
beq=ones(lpm,1);

%inequalities for target, b minimal amount of missile hit the target
A=[];
for mm=1:lpt
    for i=1:lpt*lpm
        if mod(i-1,lpt)==mm-1
            vv(1,i)=1;
        else
            vv(1,i)=0;
        end
    end
    A(mm,:)=vv;
end
b=ones(lpt,1);


%parameter
lb=zeros(lpt*lpm,1)
ub=ones(lpt*lpm,1)
b=[1 2 1];


aloc=linprog(stgg',-A,-b,Aeq,beq,lb,ub)
alocc=reshape(aloc,[lpt,lpm])'

figure(2)
plot(stgg,Marker="o",LineStyle="none")
k=1;
for i=1:lpm
    for j=1:lpt
    text(k,stgg(k),sprintf("[%d %d]",i,j));
        k=k+1;
    end
end


figure(1)
 k=1;
 m=1;
 for i=1:lpm
     for j=1:lpt
         if aloc(m)==1
             mslpos=savepos{m};
             plot3(mslpos(:,2),mslpos(:,1),-mslpos(:,3),LineWidth=2.5), hold on,axis equal
             leg{k}=sprintf("Missile %d",k);
             costtt(k)=stgg(m);
             dbtt(k)=stggg(i,j);
             idx(k)=m;
             k=k+1;
         end
             m=m+1;
    end
 end
 plot3(PT(2,:),PT(1,:),-PT(3,:),"k",Marker="square",MarkerSize=10,LineWidth=2.5,LineStyle="none");
 m=1;
 for i=1:lpm
     for j=1:lpt
         if aloc(m)==0
             mslpos=savepos{m};
             plot3(mslpos(:,2),mslpos(:,1),-mslpos(:,3),LineStyle="-."), hold on,axis equal
         end
         m=m+1;
     end
 end
 %%
leg{k}="Target";
legend(leg)
colororder(gca,"dye")
grid minor
xlabel("East");ylabel("North");zlabel("Height");
fontsize(gca,14,"points");

for i=1:lpm
    for j=1:lpt
        if alocc(i,j)==1;
            ve_aloc(i,:)=(VE(:,j))';
        end
    end
end
launch_delay=round((((max(dbtt)-dbtt))/293)',2);
dev=max(dbtt)-min(dbtt)
stdev=sqrt(var(dbtt))
AASolution=table(alocc,launch_delay,ve_aloc)

figure(2);hold on
ff=plot(idx,costtt,Marker="x",LineWidth=1.5);grid minor
legend(ff,"Optimal");
colororder(gca,"dye")
xlabel("Pairing");ylabel("Costs");
fontsize(gca,14,"points");

figure(3);hold on
plot(dbtt,LineWidth=1.5);grid minor
colororder(gca,"dye")

%%
function IACG=IACG_main(VBELC, STEL, SBELC,VE,iacg_n,iacg_kangle)
	
	VM = VBELC;											%missile velocity in earth coordinate
	R = STEL - SBELC;									%eq(1)	R=target pos - missile pos
	OMR = cross(VM,R) / norm(R)^2;	%eq(3) v

	KL = cross(R,VM) / norm(cross(R,VM));		%eq(23) v
	lamda = sum(VM.*R) / (norm(VM)*norm(R));
	lamda = acos(lamda);									%eq(30) v
	eta = lamda / (iacg_n - 1);							%eq(29) v

	%quaternion for matrix FF
	phii = (-iacg_n / (iacg_n - 1)) * lamda;			%eq(32) v
	q0 = cos(phii / 2);										%eq(35) v
	q1 = KL(1) * sin(phii / 2);
	q2 = KL(2) * sin(phii / 2);
	q3 = KL(3) * sin(phii / 2);
	%Building transformation matrix of					%eq(34) v
	v11 = (q0 * q0 + q1 * q1 - q2 * q2 - q3 * q3);
	v12 = (2 * (q1 * q2 - q0 * q3));
	v13 = (2 * (q1 * q3 + q0 * q2));
	v21 = (2 * (q1 * q2 + q0 * q3));
	v22 = (q0 * q0 - q1 * q1 + q2 * q2 - q3 * q3);
	v23 = (2 * (q2 * q3 - q0 * q1));
	v31 = (2 * (q1 * q3 - q0 * q2));
	v32 = (2 * (q2 * q3 + q0 * q1));
	v33 = (q0 * q0 - q1 * q1 - q2 * q2 + q3 * q3);
	FF=[v11 v12 v13;v21 v22 v23;v31 v32 v33];

	VF = FF * VM;													%eq(33) v
	sig = acos(sum(VF.*VE) / (norm(VF)*norm(VE)));			%eq(36) v
	OMVF1 = cross(VE,VF);
	OMVF2 = OMVF1 / norm(OMVF1);								%eq(38) v
	OMVF = OMVF2 * ((-iacg_kangle * norm(VF) * sin(sig)) / norm(R));	%eq(37)  v
	AVF = cross(OMVF,VF);						 								%eq(42) v
	azvf = sum(AVF.*KL);												%eq(44) v
	ayvf = sum(AVF.*(cross(KL,VF) / norm(cross(KL,VF))));		%eq(44) v
	wr = sum(OMR.*KL);												%eq(46) v
	ayvm = (norm(VM) * iacg_n * wr - (iacg_n - 1) * ayvf);		%eq(48) v
	azvm = (-azvf * sin(lamda) / sin(eta));							%eq(50) v

	%-------------------------------------IACG Law ----------------------------------------
	IACG = ((cross(KL,VM) / norm(cross(KL,VM))) * ayvm + KL * azvm);		%eq(51) v checked
	%time-to-impact
	ttg = norm(R) / norm(VM);
	%
end