function data_per_variabel=ambil_data_variabel(data,urutan_baris_variabel,urutan_kolom_variabel,baris_perulangan)
n=length(data(:,1));
j=0;
for i=urutan_baris_variabel:baris_perulangan:n-baris_perulangan
    j=j+1;
    data_per_variabel(j,1)=data(i,urutan_kolom_variabel);
end

end