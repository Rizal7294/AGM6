///////////////////////////////////////////////////////////////////////////////
//Definition of 'datalink' module-variables 
//Member function of class 'Missile'
//Module-variable locations are assigned to missile[750-774]
// 
//Defining and initializing module-variables
// includes also target track file downloaded from 'combus'
// 
//070523 Created by Peter H Zipfel
///////////////////////////////////////////////////////////////////////////////

#include "class_hierarchy.hpp"

using namespace std;

///////////////////////////////////////////////////////////////////////////////
void Missile::def_datalink()
{
	//Definition and initialization of module-variables
	//cmtcs

	missile[740].init("vmin", 0, "minimum missile speed", "datalink", "out", "");
	missile[741].init("vmax", 0, "maximum missile speed", "datalink", "out", "");
	missile[742].init("vd", 0, "desired missile speed", "datalink", "out", "");
	missile[743].init("ka", 0, "thrust command gain", "datalink", "out", "");
	missile[744].init("kb", 0, "multi-agent command gain", "datalink", "out", "");
	missile[745].init("cmtc", 0, "cmtc command", "datalink", "out", "scrn,plot,com");
	missile[746].init("cmtc_act", 0, "activate cmtc", "propulsion", "state", "");
	missile[747].init("cmtc_bias", 0, "(in sec), will stagger impact time by cmtc_bias amount between missiles", "datalink", "out", "");
	missile[748].init("cmtc_r", 0, "switch stg to r", "datalink", "out", "com,scrn");
	
	//datalink
	missile[750].init("mnav","int",0,"=0:no transmission; =3:data transmission - ND","datalink","out","");
    missile[751].init("STCEL",0,0,0,"Measured target coordinates - m","datalink","out","plot");
    missile[752].init("VTCEL",0,0,0,"Measured target velocity - m/s","datalink","out","");
    missile[753].init("tgt_pos",0,"Target position wrt to reference point E - m","datalink","save","");
    missile[754].init("SAEL",0,0,0,"Aircraft position - m","datalink","out","");
    missile[755].init("VAEL",0,0,0,"Aircraft velocity - m/s","datalink","out","plot");

}	
///////////////////////////////////////////////////////////////////////////////
//Datalink module
//Member function of class 'Missile'
//
// (1) The target track file is subscribed from 'combus'. It must be located in
//	   the 'combus Packet' at the following offsets: STCELx @ 2x+5 and VTCEL1 @ 2x+6,
//	   where x = 1,2,3,4,5 are the five track files published by 'Aircraft' on the 'combus Packet'
//     (x is currently limited to 5 targets; additional targets do not produce a track file). 
//     Note, x = tgt_num, the target tail number in the sequence established by 'input.asc'. 
//     'tgt_num' identifies to the MISSILE6 object in 'input.asc' the target to be attacked. 
// (2) 'Aircraft' publishes  continuously the target tracking files. The datalink of 
//     'this' missile receives the track file of the target identified by 'tgt_num'.
//     When 'Aircraft' takes a new fix, the data link recognizes that the position of 
//     the target has changed and alerts the Guidance Module  by sending out the mnav=3
//     flag, which, once received, is reset to zero by the 'guidance' module 
//
//070523 Created by Peter H Zipfel
//070914 Added aircraft position and velocity to datalink, PZi
//041924 Added more function input (int current_vehicle,int num_missile),Rizal Maulani
///////////////////////////////////////////////////////////////////////////////
void Missile::datalink(Packet *combus,int num_vehicles,int current_vehicle,int num_missile, double int_step)
{
	//local variables
	Variable *data_t=NULL;
	double tgt_pos_new(0);

	//local module-variables
	int mnav=0;

	//localizing module-variables
	//input data
	int tgt_num=missile[1].integer();
	//getting saved value
	Matrix STCEL=missile[751].vec();
	Matrix VTCEL=missile[752].vec();
	Matrix SAEL=missile[754].vec();
	Matrix VAEL=missile[755].vec();
	double tgt_pos=missile[753].real();
	double stgg = missile[484].real();
	Matrix FSPCB = missile[334].vec();	
	
	//from other modules
	double time=flat6[0].real();// for debugging
	/*
	cout << " current vehicle index-> " << current_vehicle << "\n";
	string id = combus[current_vehicle].get_id();
	data_t = combus[current_vehicle].get_data();
	Matrix test = data_t[8].vec();
	test.print();
	cout << id << " " << id[1] << " " << test.absolute() << "\n";
	cout << "num_missile" << num_missile << "\n-------------\n";
	*/
	
	//-------------------------------------------------------------------------
	//downloading from 'combus' the target track file
	string aircft_id="a1";


	//finding slot 'i' of aircraft in 'combus' (same as in vehicle_list)
	for(int i=0;i<num_vehicles;i++)
	{
		string id=combus[i].get_id();
		
		if (id==aircft_id)
		{						
			//downloading track file of target identified by 'tgt_num'
			data_t=combus[i].get_data();
			STCEL=data_t[2*tgt_num+5].vec();
			VTCEL=data_t[2*tgt_num+6].vec();

			//downloading aircraft position and velocity
			SAEL=data_t[2].vec();
			VAEL=data_t[3].vec();

		}
		//datalink sets update flag (mnav=3) if target position has changed
		tgt_pos_new=STCEL.absolute();
		if(fabs(tgt_pos-tgt_pos_new)>EPS){
			mnav=3;
			tgt_pos=tgt_pos_new;
		}

		/*if (id == "m1")
		{ 
		data_t = combus[current_vehicle].get_data();
		Matrix test = data_t[8].vec();
		test.print();
		cout << id <<" " << test.absolute() << "\n";
		//cout << id << " " << ((data_t[2 * tgt_num + 5].vec())-(data_t[2].vec())).absolute() << "\n";
		}*/
	}
	//-------------------------------------------------------------------------
	///////////////////////////////////////////////////////////////////////////////
	//CMTC communication and thrust command calculation
	//Member function of class 'Missile'
	//
	// (1) current_vehicle refers to currently active vehicle from the vehicle main loop in execution.cpp 
	// (2) 'Aircraft' publishes  continuously the target tracking files. The datalink of 
	//     'this' missile receives the track file of the target identified by 'tgt_num'.
	//     When 'Aircraft' takes a new fix, the data link recognizes that the position of 
	//     the target has changed and alerts the Guidance Module  by sending out the mnav=3
	//     flag, which, once received, is reset to zero by the 'guidance' module 
	//
	//041924 Created by Rizal Maulani
	///////////////////////////////////////////////////////////////////////////////
	
	//local variables
	double sum = 0;
	double stg = 0;
	double distance = 0;
	double distance2 = 0;
	double r = 0;
	double vm = 0;
	double cmtc_bias = 0;
	Matrix GRAVL(3, 1);

	//data from other modules and input	
	double vmass = missile[12].real();
	double thrsl = missile[26].real();
	double aexit = missile[11].real();
	double psl(101325);
	double press=flat6[52].real();

	double vmin = missile[740].real(); //in mach
	double vmax = missile[741].real(); //in mach
	double vd = missile[742].real(); //in mach
	double ka = missile[743].real();
	double kb = missile[744].real();	
	double cmtc = missile[745].real();
	double cmtc_active = missile[746].real();
	double bias = missile[747].real();
	double cmtc_r = missile[748].real();
	double ttg = missile[486].real();

	Matrix A_IACG = missile[483].vec();
	Matrix TBLC = missile[315].mat();
		
	//getting current vehicle data from combus
	data_t = combus[current_vehicle].get_data();

	//getting data from combus
	//current vehicle distance to target
	stg = data_t[10].real();
	r = (data_t[8].vec()).absolute();
	
	//pick the largest value
	//stg = fmax(r,stg);
	//current vehicle speed
	vm = (data_t[9].vec()).absolute();
	//cout << vm;
	

	/*cout  << "\n\n-------------\n";
	cout << "current vehicle index-> " << current_vehicle << "\n";
	cout << "current vehicle distance " << stg << "\n";
	cout << "vm " << vm << "\n";*/
	
	double avg =stg;
	double vavg = vm;
	double count = 0;
	for (int j = 0; j < num_missile; j++)
		{
		if (current_vehicle != j)
			{			
			data_t = combus[j].get_data();
			//other than current vehicle, j-th vehicle distance to target
			distance = data_t[10].real();
			distance2 =(data_t[8].vec()).absolute();
			
			vavg =vavg + (data_t[9].vec()).absolute();
			

			cmtc_r = cmtc_r + data_t[12].real();

			sum = sum + stg - distance;
			//sum = sum + r - distance2;
			sum = sum;

			avg = avg + distance ;
			if (stg < distance) count = count + 1;
			else count = count - 1;	

			
			//cout << "j-th vehicle index-> " << cmtc_r << "\n";
			
			//cout << "j-th vehicle index-> " << j << "\n";
			//cout << "sum= " << sum << "\n";
			}
		//if (stg < avg / num_missile) bias = bias * count;
		//else bias = -bias * count;		
		}

	stg = stg - vm * int_step;
	//update stg
	if (ttg < 10)cmtc_r = 1;
	//if (stg < r)cout<<"check";
	if (cmtc_r >= 1|| stg < r)stg = r;
	

	//calculation
	
	sum = sum + bias/2 * vavg * count;
	//cout << sum << "_____";
	//avg = avg - bias * count * num_missile;

	double fs = 0;
	double alpha = (-vmax - vmin) / 2;
	double beta = (vmax - vmin) / 2;
	double cs =(alpha+vd)/beta ;

	//gravitational bias in body coor
	GRAVL.build_vec3(0, 0, 1);
	Matrix GRAVB = TBLC * (GRAVL* AGRAV);
	
	//limiting cs
	cs = fmin(cs, 0.99);
	cs = fmax(-0.99, cs);

	//bias
	

	//invers of fs
	if (avg == 0) avg = 0.0001;
	cs = 0.5*log((-cs - 1) / (cs - 1));
	kb=kb*num_missile/avg;
	sum = (sum * kb+ cs);

	//sum = sum / stg;

	//limiting sum
	if (sum > 10){sum = 10;}
	else if (sum < -10){	sum = -10;}
	//cout <<"sum " << sum << '\n';

	fs = (exp(sum) - exp(-sum)) / (exp(sum) + exp(-sum));
	//cout << "fs " << fs << '\n'; *(vmass/thrsl)

	cmtc = ka * (-vm - (alpha - beta * fs)) - FSPCB[0];
	//cout << "current vehicle index-> " << current_vehicle << "\n";
	//cout << "cmtc " << cmtc << "\n";
	// finding lowest cmtc value of all vehicle
	for (int j = 0; j < num_missile; j++)
	{
		if (1)
		{
			data_t = combus[j].get_data();			
			cmtc_bias = (data_t[11].real());
			cmtc_bias = fmin(cmtc , cmtc_bias);
			if (cmtc_bias > 0)cmtc_bias = 0;
			//cout << "j-th vehicle index-> " << j << "\n";
			//cout << "sum= " << sum << "\n";
		}

	}
	//cmtc = cmtc + cmtc_bias - GRAVB[0];		//CMTC acceleration with IACG acceleration command parallel with vehicle center line - grav bias
	cmtc = cmtc - cmtc_bias;
	//+A_IACG[0]
	///////////////////////////////////////////////////////////////////////////////

	// 
	//loading module-variables
	//saving value
	missile[484].gets(stg);
	missile[753].gets(tgt_pos);
	//output to other modules
	missile[745].gets(cmtc);
	missile[746].gets(cmtc_active);
	missile[748].gets(cmtc_r);
	//missile[746].gets(-vm - (alpha - beta * fs));

	missile[750].gets(mnav);
	missile[751].gets_vec(STCEL); 
	missile[752].gets_vec(VTCEL);
	missile[754].gets_vec(SAEL); 
	missile[755].gets_vec(VAEL);
}
