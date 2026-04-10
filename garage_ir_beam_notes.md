# Garage Door IR Beam Reuse Notes

## Summary
- TX/RX form a break-beam pair (Genie Safe-T-Beam style)
- Wire modules **in parallel**
- Polarity does not matter (bridge rectifiers onboard)
- Best supply: **~9 V** (8–10 V works; 5 V and 11 V do not)
- RX minimum: ~7.5 V for proper detection

## Electrical Model
Supply → (TX || RX) → Rsense (100Ω, low-side) → GND

Measurement tap:
Shunt node → 10k → ADC (A0)
ADC → 1 µF → GND

## Behavior
- RX signals state via **current change**
- Locked (beam): ~1.1–1.3 V at shunt
- Blocked: ~0.28–0.32 V at shunt
- Δ ≈ 0.8–1.0 V (very strong signal)

## TX LED
- Blinking = no lock
- Useful for alignment
- Can be ignored or disabled in final build

## Optics
- Lens belongs on **receiver**
- Housing + alignment critical
- Shield RX from direct sunlight if possible

## Detection
Measure voltage at shunt (via filtered ADC tap):

- > ~0.9 V → locked
- < ~0.7 V → blocked

Recommended hysteresis:
- trip below ~0.65 V
- clear above ~0.85 V

## Analog Front-End (Final)
- **100 Ω low-side shunt**
- **10k series resistor to ADC**
- **1 µF ceramic cap to ground (at ADC pin)**
- ESP8266 onboard divider (≈3.2 V full-scale)

Result:
- Clean, stable ADC signal
- No need to decode pulse train

## Power
- Use 12 V distribution
- Regulate locally:
  - ~9 V → sensors
  - 5 V / 3.3 V → ESP

## Restart Checklist
1. Provide ~9 V regulated supply
2. Install 100 Ω low-side shunt
3. Add 10k + 1 µF filter to ADC
4. Install lens on RX
5. Read voltage with MCU
6. Apply threshold + hysteresis in software
