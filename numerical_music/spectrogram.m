function [S, f, t] = spectrogram(signal, fs, window_size)
    N = length(signal);
    num_windows = floor(N / window_size);
    half_fft = floor((2 * window_size) / 2);
    S = zeros(half_fft, num_windows);
    for k = 1:num_windows
        window = signal((k - 1) * window_size + 1:k*window_size,:);
        window = window .* hanning(window_size);
        fft_result = fft(window, 2 * window_size);
        freq_reale = abs(fft_result(1:half_fft));
        S(:, k) = freq_reale;
    end
    f = zeros(half_fft, 1);
    for i = 0:half_fft - 1
      f(i+1) = i * (fs / (2 * window_size));
    end
    t = zeros(num_windows, 1);
    for j = 0:num_windows - 1
      t(j + 1) = j * (window_size / fs);
    end
end

