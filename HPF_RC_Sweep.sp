* High-pass filter: simple capacitor-value comparison
* Each stepped value gives a separate AC response in the waveform viewer.

.include LM741.sp

.param Cfilter=10n
Vin in 0 AC 1
VCC vcc 0 12
VEE vee 0 -12

Cin in n_rc {Cfilter}
Rin n_rc n_inv 10k
Rf  out n_inv 10k
XU1 0 n_inv vcc vee out LM741

.step param Cfilter list 4.7n 10n 22n
.ac dec 100 10 100k

.end
