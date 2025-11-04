clc;
close all;
clear all;
 
Fs     = 2e8;
cosine = fileread("output_file_cos.txt");
sine   = fileread("output_file_sin.txt");


cos = str2num(cosine);
sin = str2num(sine);
L   = length(sin);



z   = cos + 1j*sin;


figure(1)
plot(linspace(-Fs/2, Fs/2, L), 20*log10(fftshift(abs((fft(z))))));

% plot(20*log10(fftshift(abs(fft(double(out.simout(1001:(2^16+1000)).*blackmanharris(2^16)))))))