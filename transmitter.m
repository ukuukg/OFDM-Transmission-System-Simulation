function [s_t] =  transmitter(s_f, CP_length_ratio)
    
    s_t=ifft(s_f);
    l=length(s_t);
    s_t=[s_t((1-CP_length_ratio)*l+1 : l)  s_t];

 % ------------------------------
		% <The transmitter>   [s_t] =  transmitter(s_f, CP_length_ratio)
		% Input:
        %   the frequency-domain symbols in all subcarriers, s_f
        %   the ratio of cyclic prefix (to the FFT/IFFT size), CP_length_ratio
        
        % Output: The time-domain waveform/function s_t, by applying inverse FFT and add the cyclic prefix.

end