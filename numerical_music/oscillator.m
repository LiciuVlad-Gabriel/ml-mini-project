function x = oscillator(freq, fs, dur, A, D, S, R)
  t = 0:1/fs:dur;
  t=t(1:end-1);
  n=length(t);
  sine_wave = sin(2*pi*freq*t);
  nrA = floor(A * fs);
  nrD = floor(D * fs);
  nrR = floor(R * fs);
  nrS = n - nrA - nrD - nrR;
  attack = linspace(0, 1, nrA);
  decay = linspace(1, S,nrD);
  sustain = S * ones(1, nrS);
  release = linspace(S, 0, nrR);
  envelope = [attack, decay, sustain, release];
  x = sine_wave .* envelope;
  x=x(:);
end

