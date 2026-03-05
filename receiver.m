function [r_f,r_s,xs] = receiver(N, h, r_t, M, CP_length_ratio, a)
        
        r_t=r_t(M*CP_length_ratio+1:M*(CP_length_ratio+1));

        %dft
        r_s=fft(r_t);

        h=[h zeros(1,M-length(h))];
        H=fft(h);

        %equalization
        r_f=r_s./H;


        %minimum distance decoding
        xs=[];
        for i=a+1:a+N
            xs=[xs ((real(r_f(i))>0)*2-1 + 1j*((imag(r_f(i))>0)*2-1))];
        end

        
        
        % ------------------------------
		% <The receiver>   [r_f,r_s,xs] = receiver(N, h r_t, M, CP_length_ratio, a)
		% Obtain the received symbols r_s in the frequency domain by removing the cyclic prefix and applying FFT. After that, do equalization and then decode the symbols by minimum-distance decoding.
		
        % Input:
        %   the received signal r_t (aka. y[n])
        %   OFDM system parameters, including N, h, M, CP_length_ratio, a
        
        % Output: Return
        %   r_f: the received symbols after doing equalization
		%	xs: the N decoded symbols after minimum distance decoding
        %   r_s: the FFT of signal that removed the cyclic prefix with channel impact
		
		
end