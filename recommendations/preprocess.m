function reduced_mat = preprocess(mat, min_reviews)
    [m,n]=size(mat);
    reduced_mat=[];
    for i=1:m
        cnt=0;
        for j=1:n
            if mat(i,j)!=0
                cnt=cnt+1;
            end
        end
        if cnt>=min_reviews
            reduced_mat=[reduced_mat;mat(i,:)];  % adauga randul valid
        end
    end
end

