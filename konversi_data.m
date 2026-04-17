function data_simulasi=konversi_data(string,n_header,n_kolom)
file_name=string;
file_id = fopen(file_name);
jumlah_kolom='%f ';
%n_kolom=5;
%n_header=headersize;
if n_kolom==1
    jumlah_kolom='%f';
else
    for i=1:n_kolom
    jumlah_kolom=insertAfter(jumlah_kolom,'%f ','%f');
    end
end
jumlah_kolom=erase(jumlah_kolom,'%f ');
C = textscan(file_id, jumlah_kolom, 'Delimiter','', 'HeaderLines', n_header);
data_simulasi=cell2mat(C(:,:));
end