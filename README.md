# OFDM Transmission System Simulation

## Overview

This project implements an end-to-end OFDM transmission system simulation in MATLAB.
The system includes modulation, OFDM signal generation, channel modeling, and performance evaluation.

The objective is to analyze SER (Symbol Error Rate) performance under different SNR conditions over an AWGN (Additive White Gaussian Noise) channel.

---

## Technical Details

The following digital signal processing and communication techniques were implemented:

- 4-QAM modulation and demodulation
- OFDM modulation using IFFT
- Cyclic Prefix (CP) insertion and removal
- AWGN channel modeling
- Frequency-domain signal processing
- Noise modeling and statistical analysis
- Symbol Error Rate (SER) computation
- SER vs SNR performance analysis

---

## OFDM Transmission Flow

The end-to-end OFDM system follows these steps:

1. **Bit Generation & Mapping**  
   - Generate random 4-QAM symbols (constellation points {1+j, 1−j, −1+j, −1−j}).

2. **OFDM Modulation**  
   - Arrange QAM symbols across multiple subcarriers.
   - Perform IFFT to convert frequency-domain symbols to time-domain OFDM symbols.
   - Insert Cyclic Prefix (CP) to mitigate inter-symbol interference (ISI).

3. **Channel Transmission**  
   - Transmit the OFDM signal through an AWGN channel.  
   - The received signal is modeled as the convolution of the transmitted signal with the channel impulse response \(h[n]\) plus AWGN noise:
     
     \[
     y[n] = (x[n] * h[n]) + w[n]
     \]

     where \(x[n]\) is the transmitted OFDM signal, \(h[n]\) is the discrete-time channel response, and \(w[n]\) is AWGN.

4. **OFDM Demodulation**  
   - Remove the cyclic prefix.
   - Perform FFT to convert time-domain signal back to frequency domain.

5. **Channel Equalization**  
   - Compensate for the channel effect on each subcarrier using the channel frequency response \(H[k]\).  
   - Apply simple Zero-Forcing equalization:

     X_hat[k] = Y[k] / H[k]

     where Y[k] is the received subcarrier, H[k] is obtained from the channel impulse response h[n], and X_hat[k] is the equalized symbol.

6. **Symbol Detection**  
   - Apply minimum Euclidean distance decoding to map equalized symbols back to transmitted QAM symbols.

7. **Performance Evaluation**  
   - Compute Symbol Error Rate (SER) by comparing transmitted and received symbols.
   - Plot SER versus SNR curve to visualize system performance.
   - Generate constellation diagrams to show symbol dispersion due to noise.

---

## Environment

Tested with:

- MATLAB R2024a
- No additional toolboxes required (base MATLAB functions only)

---

## Parameters Setting

Typical simulation parameters:

- Modulation scheme: 4-QAM (QPSK)
- Constellation points: {1+j, 1−j, −1+j, −1−j}
- Detection method: Minimum Euclidean distance decoding
- Number of subcarriers (FFT size): 2048
- Cyclic Prefix length: 256
- SNR range: 0–10 dB (2 dB step)
- Channel model: AWGN
- Number of OFDM symbols: 10000

---

## Run

1. Open MATLAB.

2. Navigate to the project directory.

3. Run the command:
   
   OFDM_transmission_system.m 

4. The simulation will:

   * Generate OFDM symbols
   * Transmit through an AWGN channel
   * Demodulate received symbols
   * Perform minimum Euclidean distance decoding
   * Compute Symbol Error Rate (SER)
   * Plot the SER vs. SNR curve

---

## Results

The simulation produces the following outputs:

* Symbol Error Rate (SER) vs. SNR performance curve
* Constellation diagram of the received symbols
* Performance evaluation of the OFDM system under an AWGN channel

Expected behavior:

* The SER decreases as SNR increases.
* The simulated SER trend follows the theoretical performance of 4-QAM modulation in an AWGN channel.

### SER vs SNR Curve

<img src="figures/ser_vs_snr.png" width="400">

The curve illustrates the relationship between SNR and symbol error rate.
As SNR increases, the SER decreases, demonstrating the expected behavior of a 4-QAM OFDM system under AWGN channel conditions.

### Constellation Diagram

<img src="figures/constellation.png" width="400">

The constellation diagram shows the received symbols after transmission through the noisy channel, where noise causes dispersion around the ideal constellation points.

---

## Project Structure

- OFDM_transmission_system.m
- transmitter.m
- receiver.m
- README.md
- figures/
  - ser_vs_snr.png
  - constellation.png