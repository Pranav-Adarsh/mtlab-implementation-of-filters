
clc; clear; close all;

% Specifications
order = 4;
Fs = 16000;              
low_cutoff = 2000;       
high_cutoff = 7000;     
ripple = 3;           

% Normalized cutoff frequencies
Wn = [low_cutoff high_cutoff]/(Fs/2);

% Design Chebyshev Type-I Bandpass Filter
[b, a] = cheby1(order, ripple, Wn, 'bandpass');

% Frequency Response
figure;
freqz(b, a, 1024, Fs);
title('Chebyshev Type-I Bandpass Filter Frequency Response');

% Pole-Zero Plot
figure;
zplane(b, a);
title('Chebyshev Type-I Bandpass Filter Pole-Zero Plot');