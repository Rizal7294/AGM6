function n=length_data(time,n_monte)
n_time=length(time);
for i=1:n_monte
for j=2:1:n_time
    if time(j-1,i)==time(j,i)
        break;
    end
end
n(:,i)=j;
end