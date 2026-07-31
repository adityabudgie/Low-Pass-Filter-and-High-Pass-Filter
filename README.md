# Active Low-Pass and High-Pass Filters in LTspice

This is a basic simulation project for first-order active low-pass and high-pass filters. Both circuits use an LM741 op-amp, a resistor-capacitor network, and a ±12 V supply. AC analysis is used to study voltage gain, cutoff frequency, frequency response, and the effect of changing the capacitor value.

The project intentionally stays at first-order filter level. It is meant to show the fundamentals clearly rather than claim an advanced filter design.

## Circuit summary

| Filter | Topology | Nominal values | Passband gain | Calculated cutoff |
| --- | --- | --- | --- | --- |
| Low-pass | Inverting, capacitor across feedback resistor | Rin = 10 kΩ, Rf = 10 kΩ, Cf = 10 nF | −1 V/V (0 dB magnitude) | 1.59 kHz |
| High-pass | Inverting, capacitor in series with input resistor | Rin = 10 kΩ, Rf = 10 kΩ, Cin = 10 nF | −1 V/V (0 dB magnitude) | 1.59 kHz |

The minus sign means that the output is inverted. The Bode magnitude plot uses the size of the gain, so a gain of −1 V/V is shown as 0 dB.

## Files

- `LPF.sp` — nominal first-order active low-pass filter
- `HPF.sp` — nominal first-order active high-pass filter
- `LPF_RC_Sweep.sp` — low-pass comparison for 4.7 nF, 10 nF, and 22 nF
- `HPF_RC_Sweep.sp` — high-pass comparison for 4.7 nF, 10 nF, and 22 nF
- `LM741.sp` — LM741 op-amp macro-model used by all simulations

## Basic theory

### Low-pass filter

The low-pass circuit allows low frequencies to pass and reduces high-frequency signals. Its transfer function is:

```text
Vout / Vin = -(Rf / Rin) / (1 + j·2πf·Rf·Cf)
```

The low-frequency gain and cutoff frequency are:

```text
Gain = -Rf / Rin
fc = 1 / (2π·Rf·Cf)
```

At the cutoff frequency, the gain magnitude is 0.707 times the passband value, which is −3.01 dB. Above cutoff, a first-order low-pass filter falls at approximately 20 dB per decade.

### High-pass filter

The high-pass circuit reduces low-frequency signals and allows higher frequencies to pass. Its transfer function is:

```text
Vout / Vin = -(Rf / Rin)·(j·2πf·Rin·Cin) / (1 + j·2πf·Rin·Cin)
```

The high-frequency gain and cutoff frequency are:

```text
Gain = -Rf / Rin
fc = 1 / (2π·Rin·Cin)
```

At cutoff, the gain is again −3.01 dB relative to the passband. Below cutoff, the first-order response rises at approximately 20 dB per decade as frequency increases.

## Theoretical calculations

For both nominal circuits:

```text
Rin = 10 kΩ
Rf  = 10 kΩ
C   = 10 nF
```

Passband gain magnitude:

```text
|Av| = Rf / Rin
     = 10 kΩ / 10 kΩ
     = 1 V/V

Gain in dB = 20 log10(1) = 0 dB
```

Cutoff frequency:

```text
fc = 1 / (2πRC)
   = 1 / (2π × 10,000 × 10 × 10^-9)
   = 1,591.5 Hz
   ≈ 1.59 kHz
```

At cutoff:

```text
|Vout / Vin| = 1 / √2 = 0.707 V/V
Gain = 20 log10(0.707) ≈ -3.01 dB
```

With the AC source set to 1 V, the plotted value `V(out)` directly represents the gain magnitude.

## Expected frequency response

These values are ideal first-order calculations and provide a quick check of the LTspice plots.

| Frequency | Low-pass magnitude | Low-pass gain | High-pass magnitude | High-pass gain |
| ---: | ---: | ---: | ---: | ---: |
| 159 Hz (`0.1fc`) | 0.995 V/V | −0.04 dB | 0.100 V/V | −20.04 dB |
| 1.59 kHz (`fc`) | 0.707 V/V | −3.01 dB | 0.707 V/V | −3.01 dB |
| 15.9 kHz (`10fc`) | 0.100 V/V | −20.04 dB | 0.995 V/V | −0.04 dB |

The simulated values can differ slightly because `LM741.sp` models a real op-amp with finite bandwidth and non-ideal behavior.

## Running the simulation in LTspice

1. Download or clone the repository and keep all `.sp` files in the same folder.
2. Open `LPF.sp` or `HPF.sp` in LTspice.
3. Click **Run**. The netlist already contains an AC sweep from 10 Hz to 100 kHz.
4. In the waveform window, choose **Plot Settings → Add Trace**.
5. Enter `dB(V(out)/V(in))` for gain in decibels. Use `ph(V(out)/V(in))` if the phase response is also required.
6. Open **View → SPICE Error Log** to see the measured gain and cutoff-frequency results.

The nominal files should show a cutoff close to 1.59 kHz. The low-pass response is nearly 0 dB below cutoff and then decreases. The high-pass response increases up to cutoff and becomes nearly 0 dB above it.

## Effect of changing the RC value

The cutoff frequency is inversely proportional to both resistance and capacitance:

```text
fc ∝ 1 / (RC)
```

For `R = 10 kΩ`, the sweep files compare these capacitor values:

| Capacitor | Calculated cutoff |
| ---: | ---: |
| 4.7 nF | 3.39 kHz |
| 10 nF | 1.59 kHz |
| 22 nF | 723 Hz |

A larger resistor or capacitor shifts the cutoff to a lower frequency. A smaller resistor or capacitor shifts it higher. The passband gain remains unchanged in these capacitor sweeps because `Rin` and `Rf` are not changed.

To view this in LTspice, run `LPF_RC_Sweep.sp` or `HPF_RC_Sweep.sp` and plot `dB(V(out)/V(in))`. LTspice displays one trace for each capacitor value.

## Issues corrected from the earlier files

- Matched the stated cutoff frequency to the actual resistor and capacitor values.
- Extended the AC sweep so the response is visible on both sides of cutoff.
- Changed the sweep from 10 linear points to 100 points per decade for a readable Bode plot.
- Replaced the corrupted model include line in the high-pass netlist.
- Used clear node names and consistent LM741 power connections.
- Added automatic measurements for passband gain, gain at cutoff, and cutoff frequency.
- Added simple capacitor sweeps to demonstrate the RC-value effect without changing the project scope.

## Practical notes and limitations

- The LM741 is powered from ±12 V and is used here for learning and simulation.
- AC analysis is a small-signal frequency-domain test. It does not show large-signal clipping or slew-rate limits.
- The filter is first order, so its roll-off is 20 dB per decade, not a sharp ideal cutoff.
- A real circuit is affected by resistor and capacitor tolerances, op-amp bandwidth, noise, loading, and supply quality.
- The output is inverted because both circuits use an inverting op-amp arrangement.

## A short interview explanation

> I simulated first-order active low-pass and high-pass filters in LTspice using an LM741 with a ±12 V supply. I selected 10 kΩ resistors and a 10 nF capacitor, giving a theoretical cutoff of about 1.59 kHz. The resistor ratio gives a passband gain magnitude of one, or 0 dB. I used AC sweeps to confirm the −3 dB cutoff and the expected 20 dB-per-decade first-order response. I also stepped the capacitor through 4.7 nF, 10 nF, and 22 nF to show that increasing RC lowers the cutoff frequency.

## Future scope

Possible next steps, without changing the current basic project, are:

- build the circuits on a breadboard and compare measured results with LTspice;
- include normal resistor and capacitor tolerances;
- compare the LM741 with a newer op-amp;
- study a second-order filter after the first-order design is fully understood.

## License

This repository keeps its existing GNU Affero General Public License v3. See `LICENSE` for details.
