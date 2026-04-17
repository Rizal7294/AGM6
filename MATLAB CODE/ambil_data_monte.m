function data_monte=ambil_data_monte(data,n_monte,n_loop)
%n_loop=1244; %1244 1751

for i=1:n_monte
    for j=1:n_loop
        if j+((i-1)*n_loop)>length(data)
            break;
        end
    data_monte(j,i)=data(j+((i-1)*n_loop));
    end
end