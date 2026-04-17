Plant AGM6 Zipfel
Dimodifikasi oleh Rizal Maulani (30 Juli 2024)

****Cara run:***
1. Buka file project AGM6.vcxproj dengan microsoft visual studio
2. Pada Solution Explorer (biasa di kolom kiri), buka AGM6 >> Resource Files >> input.asc
	input.asc adalah input untuk parameter simulasi
3. Pada Resource Files, juga terdapat file dengan nama input_TA_RIZAL......  .asc, 
	file tersebut adalah input pengujian untuk TA Rizal, terdiri dari
		>> uji tanpa kontroler 		(no control)
		>> uji roll controler 		(TestingRollControl)
		>> uji acceleration kontroler	(TestingAccControl)
		>> uji kontroler dgn pemanduan	(TestingAccControlwithGuid)
		>> uji variasi sudut IACG	(Testing IACG varied angle)
		>> uji efek N IACG		(Testing IACG Efek N)
		>> uji efek Kangle IACG		(Testing IACG Efek Kangle)
		>> Template uji CMTC		(Testing CMTC)
		>> uji salvo 3 rudal 1 target	(Testing salvo 3M1T)
			->sudut sama dan berbeda
		>> uji efek 5 rudal 3 target	(Testing salvo 5M3T)

4. Untuk menguji sistem, select all pada isi dalam file uji, kemudian copy dan paste ke dalam input.asc
5. Pastikan kode dalam mode "release", bukan "debug"
6. Run kode dengan menekan tombol "start without debugging" (Ctrl+F5)" pada taskbar di atas.
7. Tunggu simulasi selesai

****Cara plot:****
1. Buka kode matlab AAGM6_DATA.m
2. Tentukan index rudal yang ingin di plot misal [1 2 3] akan mengeplot semua data 
	untuk rudal 1, 2, dan 3 secara bertumpuk

****Cara akses data hasil pengujian:****
1. Di tempat yang sama dengan file vcxproj, terdapat folder "A_DATA_Hasil Uji"
2. Di dalam folder, terdapat sekelompok file .asc dengan nama plot(x).asc
3. file tersebut memuat data hasil pengujian untuk rudal (x) pada skenario tertentu
4. Untuk plot data, copy semua file plot(x).asc dari dalam folder
	kemudian paste pada tempat yang sama dengan file project 
	(overwrite data plot(x).asc terbaru dengan data hasil pengujian)

5. Tentukan index (x) rudal yang ingin di plot kemudian jalankan kode matlab AAGM6_DATA.m
