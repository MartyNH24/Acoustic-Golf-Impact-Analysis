%Getting audio properties
info = audioinfo('Test clap.m4a');

%import the file with audioread
%(y = signal vector, Fs = frequency)
[y, Fs] = audioread('Test clap.m4a');

%Plotting the audio waveform
plot(y)
title('Audio Waveform');
xlabel('Time');
ylabel('Amplitude');
grid on;

%Playback the audio file
p = audioplayer(y, 48000);
play(p)

%trimming the file
y = y(71000:482000, 1);
%plot new audio
plot(y);
title('Trimmed Audio Waveform');
xlabel('Samples');
ylabel('Amplitude');
grid on;

%Playback new audio file
pTrimmed = audioplayer(y, Fs);
play(pTrimmed);

%Use fft on the audio file
Y = fft(y);
N = length(Y)
f = (0:N-1) * (Fs/N); % Frequency axis
%Keeping only first half
f_half = f(1:N/2);
Y_half = abs(Y(1:N/2));

% Plot the frequency spectrum
figure;
plot(f_half, Y_half);
title('Frequency Spectrum of Trimmed Audio');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;

%isolating peaks in the frequency spectrum
[peakVal, peakIdx] = max(Y_half);
dominantFreq = f_half(peakIdx);

disp(dominantFreq);

% Spectral Centroid (Center of Mass of spectrum)
centroid = sum(f_half .* Y_half) / sum(Y_half);

% Spectral Bandwidth (Spread of Frequencies)
bandwidth = sqrt(sum(((f_half - centroid).^2) .* Y_half) / sum(Y_half));


% Band Energy (Energy in a specific frequency range)
band = (f_half > 2000 & f_half < 6000);
bandEnergy = sum(Y_half(band));