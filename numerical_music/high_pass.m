function signal = high_pass(signal, fs, cutoff_freq)
  signal = signal(:);
  n = length(signal);
  x = fft(signal);
  f = (0:n-1)' * (fs / n);

  mask = zeros(n, 1);
  for i = 1:n
    if f(i) > cutoff_freq
      mask(i) = 1;
    end
  end

  % Simetrie
  for i = 1:floor(n/2)
    j = n - i + 1;
    if mask(i) == 1
      mask(j) = 1;
    else mask(i) == 0
      mask(j) = 0;
    end
  end
  if mod(n, 2) == 1
    if f(floor(n/2) + 1) > cutoff_freq
      mask(floor(n/2) + 1) = 1;
    endif
  endif
  x = x .* mask;
  signal = ifft(x);
  signal = signal / max(abs(signal));
end
