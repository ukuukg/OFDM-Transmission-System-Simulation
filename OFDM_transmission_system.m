%% System parameters
num_of_instance = 10000;	% the number of instances/samples (per SNR value)
N = 1200;	% the number of subcarriers that are acutally used by users
M = 2048;	% the total number of subcarriers
SNR_AWGN = 0:2:10;	% SNR in dB
CP_length_ratio = 1/8;	% The length of cyclic prefix divided by the FFT size.
h = [0.3 1 0.3];	% h[n] of the channel


debug_mode = 0;	% if non-zero, print some debug information in the screen.



%%
tic;

a = floor((M-N)/2); % The first "a" sub-carriers are not used.
symbol_error_ratio = zeros(length(SNR_AWGN), num_of_instance);
SER = zeros(size(SNR_AWGN));
for k = 1:length(SNR_AWGN)
	snr = SNR_AWGN(1,k);	% the SNR value inside this for-loop
	if (debug_mode ~= 0), fprintf(1, 'SNR = %g dB: ', snr), end

	for J = 1:num_of_instance
 		if ( debug_mode ~= 0  &&  mod(J, 1000) == 0 ), fprintf(1, '%d ', J), end

		% Generate in random the 4-QAM symbols {1+j, 1-j, -1+j, -1-j} that is going to be sent in subcarriers.
 		s = ((rand(1,N)>0.5)*2-1) + 1j * ((rand(1,N)>0.5)*2-1);	% the 4-QAM symbols for N middle subcarriers.
		s_f = [zeros(1, a)  s  zeros(1, M - a - N)];	% the symbols for all M subcarriers. There are M-N non-used subcarriers; these non-used subcarriers are given zeros.
		
		
		[s_t] =  transmitter(s_f, CP_length_ratio);


		% ------------------------------
		% <The channel>   r_t = channel(s_t, h, snr)
		% Input:
        %   the transmitted signal s_t (aka. x[n])
        %   the channel_s impulse response h (aka. h[n])
        % Output: Return the received signal r_t (aka. y[n]), where
        %   y[n] = x[n] * h[n] + w[n] is the convolution of x[n]
        %   w[n] is the additive white (complex-valued) Gaussian noise.
		
		% Calculate the convolution, x[n] * h[n].
        r_t = conv(s_t, h);

        % Add the additive white (complex-valued) Gaussian noise.
		s_p = sum(abs(s_t).^2) / length(s_t);
		n_p = 10^(-snr/10)*s_p;
		noise = sqrt(n_p/2)*(randn(1,length(r_t)) + 1j * randn(1,length(r_t)));
		r_t = r_t + noise;

		
		[r_f,r_s,xs] = receiver(N, h, r_t, M, CP_length_ratio, a);
		

		% ------------------------------
		% Calculate the symbol error ratio. (Consider the N middle subcarriers only; ignore the rest M-N subcarriers.)
		count = sum(xs ~= s);
		symbol_error_ratio(k,J) = count/N;
	end
	
	SER(k) = sum(symbol_error_ratio(k,:))/(num_of_instance);
 	if (debug_mode ~= 0), fprintf(1, '\n'), end
end

toc;



figure;
semilogy(SNR_AWGN, SER);
grid on;
xlabel('SNR (dB)');
ylabel('SER');

figure;
plot(r_s(1,a+1:a+N),'*');
hold on
plot(r_f(1,a+1:a+N),'+');
legend('before equalizer','after equalizer');
xlabel('Real part');
ylabel('Imaginary part');
title('OFDM Constellation');
