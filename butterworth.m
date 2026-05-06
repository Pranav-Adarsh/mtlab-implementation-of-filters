

clc; clear; close all;

% Specifications
order = 4;
Fs = 16000;              
low_cutoff = 2000;       
high_cutoff = 7000;     

% Normalized cutoff frequencies
Wn = [low_cutoff high_cutoff]/(Fs/2);

% Design Butterworth Bandpass Filter
[b, a] = butter(order, Wn, 'bandpass');

% Frequency Response
figure;
freqz(b, a, 1024, Fs);
title('Butterworth Bandpass Filter Frequency Response');

% Pole-Zero Plot
figure;
zplane(b, a);
title('Butterworth Bandpass Filter Pole-Zero Plot');