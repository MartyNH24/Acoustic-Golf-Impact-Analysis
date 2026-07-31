%Generating Spectogram

window = 256; %size of each fragment

noverlap = 128; %overlap betweeen fragments

nfft = 1024; % FFT size

spectrogram(y, window, noverlap, nfft, Fs, 'yaxis');
colorbar;
title('Spectogram of Sound');

