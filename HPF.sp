* First-order active high-pass filter
* Inverting LM741 circuit: gain = -Rf/Rin, cutoff = 1/(2*pi*Rin*Cin)

.include LM741.sp

Vin in 0 AC 1
VCC vcc 0 12
VEE vee 0 -12

Cin in n_rc 10n
Rin n_rc n_inv 10k
Rf  out n_inv 10k

* LM741 pins: non-inverting, inverting, V+, V-, output
XU1 0 n_inv vcc vee out LM741

.op
.ac dec 100 10 100k

* Expected: about -3 dB near 1.59 kHz and 0 dB in the passband
.meas ac GainAtCutoff FIND mag(V(out)/V(in)) AT=1.5915k
.meas ac HighFrequencyGain FIND mag(V(out)/V(in)) AT=20k
.meas ac CutoffFrequency WHEN mag(V(out)/V(in))=0.707 CROSS=1

.end
