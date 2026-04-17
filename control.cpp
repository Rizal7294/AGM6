///////////////////////////////////////////////////////////////////////////////
//FILE: 'control.cpp'
//Contains 'control' module of class 'Missile'
//
//030612 Created by Peter H Zipfel
///////////////////////////////////////////////////////////////////////////////

#include "class_hierarchy.hpp"

using namespace std;

///////////////////////////////////////////////////////////////////////////////
//Definition of 'control' module-variables 
//Member function of class 'Missile'
//Module-variable locations are assigned to missile[500-599]
// (1) Selects control configurations
//		maut = |roll|navigate|
// 		  	    roll =
//					  1 original roll controler
//					  2 ADRC roll controler
//					  3 no controller			          
//				     naviagte = 0 no controller
//								1 Rate controller
//								2 Acceleration controller
//								3 ADRC acceleration controller
//								4 Double ADRC acceleration controller
// 
// 
//030612 Created by Peter H Zipfel
//100424 Modified for AGM6, PZi
///////////////////////////////////////////////////////////////////////////////
void Missile::def_control()
{
	//Definition and initialization of module-variables
	missile[500].init("maut","int",0," |roll||navigate| see control module","control","data","");
	missile[501].init("mfreeze","int",0,"=0:Unfreeze; =1:Freeze; increment for more","control","data","");
	missile[504].init("wacl",0,"Pitch nat freq of accel close loop complex pole - rad/s","control","data","plot");
	missile[505].init("zacl",0,"Damping of accel close loop complex pole - ND","control","data","");
	missile[506].init("pacl",0,"Close loop real pole - ND","control","data","");
	missile[507].init("alimit",0,"Total structural acceleration limiter - g's","control","data","");
	missile[508].init("dqlimx",0,"Pitch flap control limiter - deg","control","data","");
	missile[509].init("drlimx",0,"Yaw flap control limiter - deg","control","data","");
	missile[510].init("dplimx",0,"Roll command limiter - deg","control","data","");
	missile[511].init("phicomx",0,"Commanded roll angle - deg","control","data","plot");
	missile[512].init("wrcl",0,"Freq of roll closed loop complex pole - rad/s","control","data","");
	missile[513].init("zrcl",0,"Damping of roll closed loop pole - ND","control","data","");
	missile[514].init("yyd",0,"Yaw feed-forward derivative variable- m/s","control","state","");
	missile[515].init("yy",0,"Yaw feed-forward integration variable- m/s","control","state","");
	missile[516].init("zzd",0,"Pitch feed-forward derivative variable- m/s","control","state","");
	missile[517].init("zz",0,"Pitch feed-forward integration variable- m/s","control","state","");
	missile[519].init("dpcx",0,"Roll flap command deflection - deg","control","out","plot");
	missile[520].init("dqcx",0,"Pitch flap command deflection - deg","control","out","plot");
	missile[521].init("drcx",0,"Yaw flap command deflection - deg","control","out","plot");
	missile[524].init("GAINFB",0,0,0,"Feedback gain of rate, accel and control","control","diag","");
	missile[525].init("gainp",0,"Feed-forward gain - s^2/m","control","data","");

	missile[531].init("gkp",0,"Gain of roll rate feedback - s","control","diag","");
	missile[532].init("gkphi",0,"Gain of roll angle feedback -","control","diag","");
	missile[550].init("zetlagr",0,"Desired damping of closed rate loop - ND","control","data","");
	missile[551].init("qqcomx",0,"Pitch rate command - deg/s","control","data","");
	missile[552].init("rrcomx",0,"Yaw rate command - deg/s","control","data","plot");
	missile[560].init("zrate",0,"Zero pole of rate TR.FCT. - 1/rad","control","diag","");
	missile[561].init("grate",0,"Feedback gain of rate loop - ND","control","diag","");
	missile[562].init("wnlagr",0,"Nat freq of closed rate loop - rad/s","control","diag","");

	missile[570].init("LESOQ", 0,0,0, "LESO qx1 qx2 0", "control", "diag", "plot");
	missile[571].init("LESOR", 0, 0, 0, "LESO rx1 rx2 0", "control", "diag", "plot");
	missile[572].init("LESOAQ", 0, 0, 0, "LESO aqx1 aqx2 0", "control", "diag", "plot");
	missile[573].init("LESOAR", 0, 0, 0, "LESO arx1 arx2 0", "control", "diag", "plot");
	missile[574].init("lesou1q", 0, "LESO uq1", "control", "diag", "plot");
	missile[575].init("lesou1r", 0, "LESO ur1", "control", "diag", "plot");
	missile[576].init("LESOP", 0,0,0, "LESO for roll", "control", "diag", "plot");
	missile[577].init("u0q", 0, "u0 for pitch", "control", "diag", "plot");
	missile[578].init("u0r", 0, "u0 for yaw", "control", "diag", "plot");
	missile[579].init("kq", 1, "ADRC inner loop gain", "control", "diag", "");
	missile[580].init("bss", 1, "internal parameter bias", "control", "diag", "");

	missile[581].init("smct1", 0, "Tau 1 SMC", "control", "diag", "");
	missile[582].init("smct2", 0, "Tau 2 SMC", "control", "diag", "");
	missile[583].init("smcphi", 0, "phi SMC", "control", "diag", "");
	missile[584].init("smcs2n", 0, "Slide Surf 1", "control", "diag", "");
	missile[585].init("smcs2l", 0, "Slide Surf 2", "control", "diag", "");
	missile[586].init("oldqd", 0, "saving dq SMC", "control", "diag", "");
	missile[587].init("oldrd", 0, "saving dr SMC", "control", "diag", "");
	



	
}
///////////////////////////////////////////////////////////////////////////////
//'control' module
//Member function of class 'Missile'
// (1) Selects control configurations
//		maut = |roll|navigate|
// 		  	    roll =
//					  1 original roll controler
//					  2 ADRC roll controler
//					  3 no controller			          
//				     navigate = 0 no controller
//								1 Rate controller
//								2 Acceleration controller
//								3 ADRC acceleration controller
//								4 Double ADRC acceleration controller
// 
//
// (2) Freezes flight conditions for control response.
//     Frozen variables are: dvbe, vmach, pdynmc, thrust and mass parameters
//     Invoked by setting  mfreeze=1 and canceled by mfreeze=0.
//     For sequential maneuvers increment mfreeze by "1"
//
//030612 Created by Peter H Zipfel
//100424 Modified for AGM6, PZi
///////////////////////////////////////////////////////////////////////////////
void Missile::control(double int_step)
{
	//localizing module-variables
	//input data
	int maut=missile[500].integer();
	//-------------------------------------------------------------------------
	//return if no control
	if(maut==0) return;
	double maut1 = maut / 10;
	double maut2 = (maut % 10);
	//calling roll position controller
	if (maut1 == 1)control_roll();
	if (maut1 == 2)control_roll_adrc(int_step);
	//control_acc_adrc(int_step);

	//calling rate controller
	if (maut2 == 1) control_rate();
	//calling acceleration controller
	if (maut2 == 2) control_accel(int_step);
	if (maut2 == 3) control_acc_adrc(int_step);
	if (maut2 == 4) control_acc_double_adrc(int_step);
	if (maut2 == 5) control_acc_SMC_test(int_step);
	//-------------------------------------------------------------------------
}	
///////////////////////////////////////////////////////////////////////////////
// ADRC Roll controller
//Member function of class 'Missile'
//Feedback signals are: body rate (gyro) and roll angle from INS
// (1) Calculates gains
// (2) Calculates commanded roll control
//
//
//050524 Created by Rizal Maulani
///////////////////////////////////////////////////////////////////////////////
void Missile::control_roll_adrc(double int_step)
{
	//localizing module-variables
	//input data 
	double wnact = missile[605].real(); // nat freq of controller
	double dplimx = missile[510].real();
	double phicomx = missile[511].real();
	double wrcl = missile[512].real();
	double zrcl = missile[513].real();
	double dpcx = missile[519].real();
	Matrix LESOP = missile[576].vec();

	//input from other modules
	double time = flat6[0].real();
	double pdynmc = flat6[57].real();
	double dlp = missile[150].real();
	double dld = missile[151].real();
	Matrix WBECB = missile[306].vec();
	double phiblcx = missile[335].real();

	//LESO
	double pp = WBECB[0];
	double lesop1 = LESOP[0];
	double lesop2 = LESOP[1];
	double lesop3 = LESOP[2];
	//wnact = pow(wnact, 1/3.0);
	double l1 = 3 * wnact;
	double l2 = 3 * wnact * wnact;
	double l3 = wnact * wnact * wnact;

	lesop3 = lesop3 - (l3 * (lesop1 - phiblcx*RAD))*int_step;
	lesop2 = lesop2 + (lesop3 + dld *dpcx*RAD - l2 * (lesop1 - phiblcx*RAD)) * int_step;
	lesop1 = lesop1 + (lesop2  - l1 * (lesop1 - phiblcx*RAD)) * int_step;
	//cout << "lesop1 - phi" << lesop1 - phiblcx << "\n";
	//cout << "lesop2 - pp" << lesop1 - pp << "\n";

	//calculating command
	double kd = 2 * zrcl * wrcl;
	double kp = wrcl * wrcl;
	double u0 = kp * (phicomx * RAD - phiblcx * RAD)  - kd * pp;
	//cout << "phicomx - phiblcx ADRC " << phicomx - phiblcx << "\n";
	dpcx = DEG * (u0 - lesop3) / dld;
	//cout << (lesop3) << "\n";
	//limiting roll command
	if (fabs(dpcx) > dplimx)
		dpcx = dplimx * sign(dpcx);

	LESOP.build_vec3(lesop1, lesop2, lesop3);
	//loading module-variables
	missile[519].gets(dpcx);
	missile[576].gets_vec(LESOP);
}
///////////////////////////////////////////////////////////////////////////////
//SMC acceleration controller
// 
// 
//Member function of class 'Missile'
//Feedback signals are: body rate (gyro) and acceleration from INS
// (1) Calculates gains
// (2) Calculates commanded acceleration control
//
//040426 Created by Rizal Maulani
///////////////////////////////////////////////////////////////////////////////
void Missile::control_acc_SMC_test(double int_step)
{
	//input data
	double wacl = missile[504].real();
	double zacl = missile[505].real();
	double pacl = missile[506].real();
	double wnact = missile[605].real(); // nat freq of controller
	double alimit = missile[507].real();
	double dqlimx = missile[508].real();
	double drlimx = missile[509].real();


	//input from other modules	
	double dqcx = missile[520].real(); // commanded pitch flap delfection - deg
	double drcx = missile[521].real(); // commanded yaw flap delfection - deg	
	double bss = missile[580].real();

	//SMC
	double smct1 = missile[581].real();
	double smct2 = missile[582].real();
	double smcphi = missile[583].real();
	double smcs2n = missile[584].real();
	double smcs2l = missile[585].real();
	double oldqd = missile[586].real();
	double oldrd = missile[587].real();



	//input from other modules
	double time = flat6[0].real();
	double pdynmc = flat6[57].real();
	double dvbe = flat6[236].real();
	double ancomx = missile[402].real();
	double alcomx = missile[403].real();
	double dna = missile[145].real();
	double dma = bss * missile[147].real();
	double dmq = bss * missile[148].real();
	double dmd = missile[149].real();
	double dnd = bss * missile[146].real();
	Matrix FSPCB = missile[334].vec();
	Matrix WBECB = missile[306].vec();

	//local variables

	double phi(0);
	double qq = WBECB[1];
	double rr = WBECB[2];
	double an = -FSPCB[2];
	double al = FSPCB[1];

	//structural total acceleration limiter
	double aa = sqrt(alcomx * alcomx + ancomx * ancomx);
	if (aa > alimit) aa = alimit;
	if (fabs(ancomx) < SMALL && fabs(alcomx) < SMALL)
		phi = 0.;
	else
		phi = atan2(ancomx, alcomx);
	alcomx = aa * cos(phi);
	ancomx = aa * sin(phi);

	////////////////////////////////////////////////////////////////////////////
	// (fabs(dvbe) < 0.001)	dvbe = 1;
	// (fabs(dna) < 0.001)	dna = 0.001;

	double f1n = -(dna * an / dvbe); 
	double f1l = -(dna * al / dvbe);

	//ut << "f1n = " << f1n << "\n";

	double f2n = dmq * qq + dma * an / dna;
	double f2l = dmq * rr + dma * al / dna;


	double qc = (-f1n +  (AGRAV * ancomx - an) / smct1) / dna;
	double rc = (-f1l +  (AGRAV * alcomx - al) / smct1) / dna;


	double newqd = (qq - qc)  / smct2 ;
	double newrd = (rr - rc)  / smct2 ;

	smcs2n = integrate(newqd, oldqd, smcs2n, int_step);	
	smcs2l = integrate(newrd, oldrd, smcs2l, int_step);
	oldqd = newqd;
	oldrd = newrd;

	double deln = smcs2n + qq;
	double dell = smcs2l + rr;

	// saturation of the sliding surface
	double sat_deln = deln / smcphi;
	if (fabs(sat_deln) > 1)
		sat_deln = sign(sat_deln);

	double sat_dell = dell / smcphi;
	if (fabs(sat_dell) > 1)
		sat_dell = sign(sat_dell);


	double u1q = ( - f2n + (qc - qq) / smct2 - sat_deln) / dmd;
	double u1r = ( - f2l + (rc - rr) / smct2 - sat_dell) / dmd;

	
	dqcx = DEG * u1q ;
	drcx = DEG * u1r ;

	//cout << "err_q = " << lesou1q - qq << "\n";
	//cout << "err_r = " << lesou1r - rr << "\n\n";

	//control command limiter
	if (fabs(dqcx) > dqlimx)
		dqcx = dqlimx * sign(dqcx);
	if (fabs(drcx) > drlimx)
		drcx = drlimx * sign(drcx);

	missile[584].gets(smcs2n);
	missile[585].gets(smcs2l);
	missile[586].gets(oldqd);
	missile[587].gets(oldrd);
	
	missile[520].gets(dqcx);
	missile[521].gets(drcx);



	//cout << "u0q u0r >>> " << u0q << " " << u0r << " " << arlesoz1 - al<< "\n";
}
///////////////////////////////////////////////////////////////////////////////
//Double ADRC acceleration controller
// augment inner and outer loop of acceleration with ADRC,
// reducing it to a double integrator
// 
//Member function of class 'Missile'
//Feedback signals are: body rate (gyro) and acceleration from INS
// (1) Calculates gains
// (2) Calculates commanded acceleration control
//
//050524 Created by Rizal Maulani
///////////////////////////////////////////////////////////////////////////////
void Missile::control_acc_double_adrc(double int_step)
{
	//input data
	double wacl = missile[504].real();
	double zacl = missile[505].real();
	double pacl = missile[506].real();
	double wnact = missile[605].real(); // nat freq of controller
	double alimit = missile[507].real();
	double dqlimx = missile[508].real();
	double drlimx = missile[509].real();
	//LESO
	Matrix LESOQ = missile[570].vec();
	Matrix LESOR = missile[571].vec();
	Matrix LESOAQ = missile[572].vec();
	Matrix LESOAR = missile[573].vec();
	double qlesoz1 = LESOQ[0];
	double qlesoz2 = LESOQ[1];
	double rlesoz1 = LESOR[0];
	double rlesoz2 = LESOR[1];
	double aqlesoz1 = LESOAQ[0];
	double aqlesoz2 = LESOAQ[1];
	double arlesoz1 = LESOAR[0];
	double arlesoz2 = LESOAR[1];
	double lesou1q = missile[574].real();
	double lesou1r = missile[575].real();
	double u0q = missile[577].real();
	double u0r = missile[578].real();
	double kq = missile[579].real();
	double bss = missile[580].real();
	//input from other modules
	Matrix WBECB = missile[306].vec(); //computed angular velocity rad/s
	double dmd=missile[149].real(); //M_delta -> b
	double dna=missile[145].real(); //N_alpha
	double qqx = flat6[161].real(); //pitch rate in body axes
	double dqcx = missile[520].real(); // commanded pitch flap delfection - deg
	double drcx = missile[521].real(); // commanded yaw flap delfection - deg
	double dvbe = flat6[236].real(); // missile speed
	double ancomx =missile[402].real();
	double alcomx =missile[403].real();
	double all = missile[410].real();
	double ann = missile[411].real();
	Matrix FSPCB = missile[334].vec();
	//local variables

	double phi(0);
	double qq = WBECB[1];
	double rr = WBECB[2];
	double w01 = (wacl);	//outer accel loop nat freq = desired controller freq
	double w02 = (wnact);	//inner pitch rate loop nat freq = actuator nat freq
	double l11 = 2 * w01;
	double l12 = w01 * w01;
	double l21 = 2 * w02;
	double l22 = w02 * w02;
	double an = -FSPCB[2];
	double al = FSPCB[1];

	//structural total acceleration limiter
	double aa = sqrt(alcomx * alcomx + ancomx * ancomx);
	if (aa > alimit) aa = alimit;
	if (fabs(ancomx) < SMALL && fabs(alcomx) < SMALL)
		phi = 0.;
	else
		phi = atan2(ancomx, alcomx);
	alcomx = aa * cos(phi);
	ancomx = aa * sin(phi);

	//gain calculation
	//wacl = 4;
	//zacl = 1;
	double kg = 2*zacl*wacl;  
	double kac = wacl * wacl;

	//LESO of pitch rate (inner loop)
	qlesoz2 = qlesoz2 - (l22 * (qlesoz1 - qq)) * int_step;
	qlesoz1 = qlesoz1 + (qlesoz2 + dmd * dqcx * RAD - l21 * (qlesoz1 - qq)) * int_step;	
	//LESO of yaw rate (inner loop)
	rlesoz2 = rlesoz2 - (l22 * (rlesoz1 - rr)) * int_step;
	rlesoz1 = rlesoz1 + (rlesoz2 + dmd * drcx * RAD - l21 * (rlesoz1 - rr)) * int_step;
	//LESO of normal acceleration (outer loop)
	aqlesoz2 = aqlesoz2 - l12 * (aqlesoz1 - an) * int_step;
	aqlesoz1 = aqlesoz1 + (aqlesoz2 + dna * qq - l11 * (aqlesoz1 - an)) * int_step;
	//LESO of lateral acceleration (outer loop)
	arlesoz2 = arlesoz2 - l12 * (arlesoz1 - al) * int_step;
	arlesoz1 = arlesoz1 + (arlesoz2 + dna * rr - l11 * (arlesoz1 - al)) * int_step;
	//calculating command to inner loop qref=leso u1

	u0q = (AGRAV * ancomx - an) * kac - qq * kg;
	u0r = (AGRAV * alcomx - al) * kac - rr * kg;

	lesou1q = (u0q - aqlesoz2) / dna; //qref
	lesou1r = (u0r - arlesoz2) / dna; //rref
	//calculating command for fin deflection
	double u1q = (lesou1q-qq) * kq; //kg*qq
	double u1r = (lesou1r-rr) * kq;
	dqcx = DEG * (u1q - qlesoz2) / dmd;
	drcx = DEG * (u1r - rlesoz2) / dmd;

	//cout << "err_q = " << lesou1q - qq << "\n";
	//cout << "err_r = " << lesou1r - rr << "\n\n";

	//control command limiter
	if (fabs(dqcx) > dqlimx)
		dqcx = dqlimx * sign(dqcx);
	if (fabs(drcx) > drlimx)
		drcx = drlimx * sign(drcx);

	//updating value for next iteration
	LESOQ.build_vec3(qlesoz1, qlesoz2, 0);
	LESOR.build_vec3(rlesoz1, rlesoz2, 0);
	LESOAQ.build_vec3(aqlesoz1, aqlesoz2, 0);
	LESOAR.build_vec3(arlesoz1, arlesoz2, 0);
	//cout << "error qz1 " << qlesoz1 - qq << "\n";
	//cout << "error rz1 " << rlesoz1 - rr << "\n";
	//cout << "kg :" << kg << ", kac :" << kac << ", kc :" << kc << "\n";
	missile[570].gets_vec(LESOQ); 
	missile[571].gets_vec(LESOR);
	missile[572].gets_vec(LESOAQ);
	missile[573].gets_vec(LESOAR);
	missile[574].gets(lesou1q);
	missile[575].gets(lesou1r);
	missile[520].gets(dqcx);
	missile[521].gets(drcx);

}
///////////////////////////////////////////////////////////////////////////////
//ADRC acceleration controller
// augment inner pitch rate loop with ADRC,
// reducing inner loop to a single integrator 
// that enable second order pole placement 
//Member function of class 'Missile'
//Feedback signals are: body rate (gyro) and acceleration from INS
// (1) Calculates gains
// (2) Calculates commanded acc control
//
//050524 Created by Rizal Maulani
///////////////////////////////////////////////////////////////////////////////
void Missile::control_acc_adrc(double int_step)
{
	//input data
	double wacl =missile[504].real();
	double zacl = missile[505].real();
	double wnact = missile[605].real(); // nat freq of controller
	double alimit = missile[507].real();
	double dqlimx = missile[508].real();
	double drlimx = missile[509].real();

	//LESO
	Matrix LESOQ = missile[570].vec();
	Matrix LESOR = missile[571].vec();
	double qlesoz1 = LESOQ[0];
	double qlesoz2 = LESOQ[1];
	double rlesoz1 = LESOR[0];
	double rlesoz2 = LESOR[1];

	//input from other modules
	Matrix WBECB = missile[306].vec(); //computed angular velocity rad/s
	double dmd = missile[149].real(); //M_delta -> b
	double dna = missile[145].real(); //N_alpha
	double qqx = flat6[161].real(); //pitch rate in body axes
	double dqcx = missile[520].real(); // commanded pitch flap delfection - deg
	double drcx = missile[521].real(); // commanded yaw flap delfection - deg
	double dvbe = flat6[236].real(); // missile speed
	double ancomx =missile[402].real();
	double alcomx =missile[403].real();
	double all = missile[410].real();
	double ann = missile[411].real();
	Matrix FSPCB = missile[334].vec();	

	//local variables
	double phi(0);
	double qq = WBECB[1];
	double rr = WBECB[2];
	double w0 = (wnact);
	double l1 = 2 *w0 ;
	double l2 = w0 * w0;
	double an = -FSPCB[2];
	double al = FSPCB[1];

	//structural total acceleration limiter
	double aa = sqrt(alcomx * alcomx + ancomx * ancomx);
	if (aa > alimit) aa = alimit;
	if (fabs(ancomx) < SMALL && fabs(alcomx) < SMALL)
		phi = 0.;
	else
		phi = atan2(ancomx, alcomx);
	alcomx = aa * cos(phi);
	ancomx = aa * sin(phi);

	//LESO of pitch
	qlesoz2 = qlesoz2 - (l2 * (qlesoz1 - qq)) * int_step;
	qlesoz1 = qlesoz1 + (qlesoz2 + dmd * dqcx * RAD - l1* (qlesoz1 - qq)) * int_step;
	//LESO of yaw
	rlesoz2 = rlesoz2 - (l2 * (rlesoz1 - rr)) * int_step;
	rlesoz1 = rlesoz1 + (rlesoz2 + dmd * drcx * RAD - l1* (rlesoz1 - rr)) * int_step;

	//gain calculation
	double kg = (2 * wacl * zacl - dna / dvbe);  
	double kac = wacl * wacl / dna - kg / dvbe;
	double kc = wacl * wacl /(kac*dna);

	//pitch command 
	double u0q = kac*(kc* AGRAV * ancomx-an)-kg* qq;
	double uq = (u0q - qlesoz2) / dmd;
	dqcx = uq * DEG;
	//yaw command
	double u0r = kac * (kc * AGRAV * alcomx - al) - kg * rr;
	double ur = (u0r - rlesoz2) / dmd;
	drcx = ur * DEG;

	//control command limiter
	if (fabs(dqcx) > dqlimx)
		dqcx = dqlimx * sign(dqcx);
	if (fabs(drcx) > drlimx)
		drcx = drlimx * sign(drcx);


	//updating value for next iteration
	LESOQ.build_vec3(qlesoz1, qlesoz2,0);
	LESOR.build_vec3(rlesoz1, rlesoz2, 0);
	//cout << "error qz1 " << qlesoz1 - qq << "\n";
	//cout << "error rz1 " << rlesoz1 - rr << "\n";
	//cout << "kg :" << kg << ", kac :" << kac << ", kc :" << kc << "\n";
	missile[570].gets_vec(LESOQ);
	missile[571].gets_vec(LESOR);

	missile[520].gets(dqcx);
	missile[521].gets(drcx);
	
}
///////////////////////////////////////////////////////////////////////////////
//Roll controller
//Member function of class 'Missile'
//Feedback signals are: body rate (gyro) and roll angle from INS
// (1) Calculates gains
// (2) Calculates commanded roll control
//
//030612 Created by Peter H Zipfel
///////////////////////////////////////////////////////////////////////////////
void Missile::control_roll()
{
	//local module-variables
	double gkp(0);
	double gkphi(0);
	double dpcx(0);

	//localizing module-variables
	//input data
	double dplimx=missile[510].real();
	double phicomx=missile[511].real();
	double wrcl=missile[512].real();
	double zrcl=missile[513].real();
	//input from other modules
	double time=flat6[0].real();
	double pdynmc=flat6[57].real();
	double dlp =missile[150].real();
	double dld =missile[151].real();
	Matrix WBECB=missile[306].vec();
	double phiblcx=missile[335].real();
	//-------------------------------------------------------------------------
	//calculating gains
	gkp=(2.*zrcl*wrcl+dlp)/dld;
    gkphi=wrcl*wrcl/dld;

	//roll position control
	double pp=WBECB[0];
    double ephi=gkphi*(phicomx-phiblcx)*RAD;
    double dpc=ephi-gkp*pp;
    dpcx=dpc*DEG;
	//cout << "phicomx - phiblcx     " << phicomx - phiblcx << "\n";
	//limiting roll command
	if(fabs(dpcx)>dplimx)
		dpcx=dplimx*sign(dpcx);
	//-------------------------------------------------------------------------
	//loading module-variables
	//output to other modules
	missile[519].gets(dpcx);
	//diagnostics
	missile[531].gets(gkp);
	missile[532].gets(gkphi);
}
///////////////////////////////////////////////////////////////////////////////
//Rate controller for pitching and yawing
//Member function of class 'Missile'
//Feedback signals are: body rate (gyro) from INS
// (1) Calculates rate gyro feedback gain
// (2) Calculates commanded pitch and yaw control
//
//030612 Created by Peter H Zipfel
///////////////////////////////////////////////////////////////////////////////
void Missile::control_rate()
{
	//local module-variables
	double zrate(0);
	double grate(0);
	double wnlagr(0);
	double dqcx(0);
	double drcx(0);

	//localizing module-variables
	//input data
	double zetlagr=missile[550].real();
	double qqcomx=missile[551].real();
	double rrcomx=missile[552].real();
	//input from other modules
	double time=flat6[0].real();
	double dvbe=flat6[236].real();
	double dna=missile[145].real();
	double dnd=missile[146].real();
	double dma=missile[147].real();
	double dmq=missile[148].real();
	double dmd=missile[149].real();
	Matrix WBECB=missile[306].vec();
	//-------------------------------------------------------------------------
	//parameters of open loop angular rate transfer function
    zrate=dna/dvbe-dma*dnd/(dvbe*dmd);
    double aa=dna/dvbe-dmq;
    double bb=-dma-dmq*dna/dvbe;

	//feedback gain of rate loop, given desired close loop 'zetlager'
    double dum1=(aa-2.*zetlagr*zetlagr*zrate);
    double dum2=aa*aa-4.*zetlagr*zetlagr*bb;
    double radix=dum1*dum1-dum2;
    if(radix<0.)radix=0.;
	if(fabs(dmd)<SMALL)dmd=SMALL*sign(dmd);
    grate=(-dum1+sqrt(radix))/(-dmd);

    //diagnostics: natural frequency of closed rate loop
    double dum3=grate*dmd*zrate;
    radix=bb+dum3;
    if(radix<0.)radix=0.;
    wnlagr=sqrt(radix);

	//commanded pitch and yaw control fins
	double qq=WBECB[1];
	double rr=WBECB[2];
	dqcx=DEG*grate*qq-qqcomx;
	drcx=DEG*grate*rr-rrcomx;
	//-------------------------------------------------------------------------
	//loading module-variables
	//output to other modules
	missile[520].gets(dqcx);
	missile[521].gets(drcx);
	//diagnostics
	missile[560].gets(zrate);
	missile[561].gets(grate);
	missile[562].gets(wnlagr);
}
///////////////////////////////////////////////////////////////////////////////
//Acceleration controller for normal and lateral planes
//Member function of class 'Missile'
//Employs pole placement technique (no matrix inversion required) 
//Feedback signals are: body rate (gyro) and acceleration (accel) from INS
//
// (1) Calculates two feedback and one feed-forward gains
//     based on input of dominant closed loop conjugate complex
//     roots
// (2) Calculates the commanded pitch and control deflections
//
//030612 Created by Peter H Zipfel
///////////////////////////////////////////////////////////////////////////////
void Missile::control_accel(double int_step)
{
	//local variables
	double phi(0);

	//local module-variables
	Matrix GAINFB(3,1);
	double dqcx(0);
	double drcx(0);

	//localizing module-variables
	//input data
	double wacl=missile[504].real();
	double zacl=missile[505].real();
	double pacl=missile[506].real();
	double alimit=missile[507].real();
	double dqlimx=missile[508].real();
	double drlimx=missile[509].real();
	double gainp=missile[525].real();
	double bss = missile[580].real();
	//input from other modules
	double time=flat6[0].real();
	double pdynmc=flat6[57].real();
	double dvbe=flat6[236].real();
	double ancomx =missile[402].real();
	double alcomx =missile[403].real();
	double dna=missile[145].real();
	double dma=bss*missile[147].real();
	double dmq=bss*missile[148].real();
	double dmd=missile[149].real();
	double dnd=bss*missile[146].real();
	Matrix FSPCB=missile[334].vec();
	Matrix WBECB=missile[306].vec();
	//state variables
	double yyd=missile[514].real();
	double yy=missile[515].real();
	double zzd=missile[516].real();
	double zz=missile[517].real();
	//-------------------------------------------------------------------------
	//structural total acceleration limiter
	double aa=sqrt(alcomx*alcomx+ancomx*ancomx);
	if(aa>alimit) aa=alimit;
	if(fabs(ancomx)<SMALL&&fabs(alcomx)<SMALL)
		phi=0.;
	else
		phi=atan2(ancomx,alcomx);
	alcomx=aa*cos(phi);
	ancomx=aa*sin(phi);

	//gain calculation for pitch and yaw
	double gainfb3=wacl*wacl*pacl/(dna*dmd);
	double gainfb2=(2*zacl*wacl+pacl+dmq-dna/dvbe)/dmd;
	double gainfb1=(wacl*wacl+2*zacl*wacl*pacl+dma+dmq*dna/dvbe
				-gainfb2*dna*dmd/dvbe)/(dna*dmd)-gainp;

	//pitch loop acceleration controller, pitch control command
	double qq=WBECB[1];
	double fspb3=FSPCB[2];			
	double zzd_new=AGRAV*ancomx+fspb3;
	zz=integrate(zzd_new,zzd,zz,int_step);
	zzd=zzd_new;
	double dqc=-gainfb1*(-fspb3)-gainfb2*qq+gainfb3*zz+gainp*zzd;
	dqcx=dqc*DEG;

	//yaw loop acceleration controller, yaw control command
	double rr=WBECB[2];
	double fspb2=FSPCB[1];			
	double yyd_new=AGRAV*alcomx-fspb2;
	yy=integrate(yyd_new,yyd,yy,int_step);
	yyd=yyd_new;
	double drc=-gainfb1*fspb2-gainfb2*rr+gainfb3*yy+gainp*yyd;
	drcx=drc*DEG;

	//control command limiter
	if(fabs(dqcx)>dqlimx)
		dqcx=dqlimx*sign(dqcx);
	if(fabs(drcx)>drlimx)
		drcx=drlimx*sign(drcx);

	//diagnostic of yaw-gains 
	GAINFB.build_vec3(gainfb1,gainfb2,gainfb3);
	//--------------------------------------------------------------------------
	//loading module-variables
	//state variables
	missile[514].gets(yyd);
	missile[515].gets(yy);
	missile[516].gets(zzd);
	missile[517].gets(zz);
	//output to other modules
	missile[520].gets(dqcx);
	missile[521].gets(drcx);
	//diagnostics
	missile[524].gets_vec(GAINFB);
}
