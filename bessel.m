clc; clear; close all;

% Specifications
order = 4;
Fs = 16000;                 % Sampling frequency
low_cutoff = 2000;          
high_cutoff = 7000;

% Step 1: Get lowpass prototype
[z,p,k] = besself(order, 1);  % Analog Bessel lowpass prototype

% Step 2: Convert to bandpass
W0 = 2*pi*sqrt(low_cutoff*high_cutoff); % Center frequency (rad/s)
Bw = 2*pi*(high_cutoff - low_cutoff);   % Bandwidth (rad/s)

% Correct lp2bp usage - convert to transfer function first
[num,den] = zp2tf(z,p,k);
[num_band,den_band] = lp2bp(num, den, W0, Bw);

% Step 3: Bilinear transform
[b,a] = bilinear(num_band, den_band, Fs);

% Step 4: Frequency Response
figure;
freqz(b, a, 1024, Fs);
title('Bessel Bandpass Filter Frequency Response');

% Step 5: Pole-Zero Plot
figure;
zplane(b, a);
title('Bessel Bandpass Filter Pole-Zero Plot');