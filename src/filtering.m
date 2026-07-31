%filters
hp = hpFilter;
[b_hp, a_hp] = tf(hp);

lp = lpFilter;
[b_lp, a_lp] = tf(lp);

bp = bpFilter;
[b_bp, a_bp] = tf(bp);


y_hp = filtfilt(b_hp, a_hp, y);
y_lp = filtfilt(b_lp, a_lp, y_hp);
y_bp = filtfilt(b_bp, a_bp, y);


%Creating hamming window to prevent spectral leakage
w = hamming(length(y_bp));
y_win = y_bp .* w;


% Automatic detection of impact
threshold = 0.4 * max(abs(y_bp));
impact_idx = find(abs(y_bp) > threshold, 1, 'first');
impactSegment = y_bp(impact_idx : impact_idx + segmentLength);

%Extract clean impact window
segmentLength = round(0.02 * Fs);   % 20 ms window


%Re-running FFT on new signal
Y = fft(y_win);
N = length(y_win);
f = (0:N-1) * (Fs/N);

Y_half = abs(Y(1:N/2));
f_half = f(1:N/2);

figure;
plot(f_half, Y_half);
xlim([0 8000]);
title('Filtered + Windowed FFT');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;

%Spectrogram
window   = 512;
noverlap = 256;
nfft     = 2048;

figure;
spectrogram(y_win, window, noverlap, nfft, Fs, 'yaxis');
title('Filtered Full-Signal Spectrogram');
colorbar;

