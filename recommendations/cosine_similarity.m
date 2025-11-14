function similarity = cosine_similarity(A, B)
    n = length(A);
    S = 0;
    for i = 1:n
        S = S + A(i) * B(i);
    end
    similarity = S / (norm(A) * norm(B));
end

