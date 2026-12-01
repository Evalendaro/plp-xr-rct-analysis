function [norm1,norm2] = normalizePRI(PRI)

norm1=zeros(size(PRI));
norm2=zeros(size(PRI));

for i=1:size(PRI,1)
    for k=1:size(PRI,2)
        norm1(i,k)= PRI(i,k)- PRI(i,1);
    end
end
for j=1:size(PRI,1)
    for jj=1:size(PRI,2)
        norm2(j,jj) = (PRI(j,jj) - PRI(j,1))/max(PRI(j,:));
    end
end

return