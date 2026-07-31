%Generating Spectogram

window = 512; %size of each fragment

noverlap = 256; %overlap betweeen fragments

nfft = 2048; % FFT size

spectrogram(y, window, noverlap, nfft, Fs, 'yaxis');
colorbar;
title('Spectogram of Sound');


%DYNAMIC FEATURES
%Peak Frequency Over Time
[S, F, T] = spectrogram(y, window, noverlap, nfft, Fs);

%magnitude
S_mag = abs(S);

%dominant frequency at each fragment
[~, idx] = max(S_mag);
peakFreqOverTime = F(idx);

%Energy Decay Curve
energyOverTime = sum(S_mag, 1);

%Resonant Band Duration
threshold = 0.2 * max(S_mag(:));   % 20% of max magnitude
modePersistence = sum(S_mag > threshold, 2);

%High-Frequency burst duration
hf_band = F > 4000 & F < 8000;
hf_energy = sum(S_mag(hf_band, :), 1);

%Spectral Flux
flux = sum(abs(diff(S_mag, 1, 2)), 1);

%Band-Specific Energy
band = F > 1000 & F < 3000;
bandEnergyOverTime = sum(S_mag(band, :), 1);