* First-order active low-pass filter
* Inverting LM741 circuit: gain = -Rf/Rin, cutoff = 1/(2*pi*Rf*Cf)

.include LM741.sp

Vin in 0 AC 1
VCC vcc 0 12
VEE vee 0 -12

Rin in n_inv 10k
Rf  out n_inv 10k
Cf  out n_inv 10n

* LM741 pins: non-inverting, inverting, V+, V-, output
XU1 0 n_inv vcc vee out LM741

.op
.ac dec 100 10 100k

* Expected: 0 dB at low frequency and about -3 dB near 1.59 kHz
.meas ac LowFrequencyGain FIND mag(V(out)/V(in)) AT=100
.meas ac GainAtCutoff FIND mag(V(out)/V(in)) AT=1.5915k
.meas ac CutoffFrequency WHEN mag(V(out)/V(in))=0.707 CROSS=1

.end
