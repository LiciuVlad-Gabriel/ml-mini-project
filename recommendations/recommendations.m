function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
    mat = read_mat(path);
    mat = preprocess(mat, min_reviews);
    [~, ~, V] = svds(mat, num_features);

    liked = V(liked_theme, :);

    % 5. Calculeaza similaritatile între liked si toate temele
    n = length(V);
    similarity = zeros(n, 1);
    for i = 1:n
        similarity(i) = cosine_similarity(V(i, :), liked);
    end

    % 6. Eliminam tema deja liked
    similarity(liked_theme) = -1000000;

    % 7. Alege cele mai similare num_recoms
    [~, indices] = sort(similarity, 'descend');
    recoms = indices(1:num_recoms);
    recoms=recoms';
end

