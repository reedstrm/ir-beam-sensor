# Garage Door IR Beam Reuse Notes

## Summary
- TX/RX form a break-beam pair (Genie Safe-T-Beam style)
- Wire modules **in parallel** with a **~50Ω series resistor**
- Polarity does not matter: both modules have rectifier bridges to correct polarity
- Best supply: **~9 V** (8–10 V works; 5 V and 11V do not)
- RX only: 7.5 V minimum for detect function

## Electrical Model
Supply → Rsense (~50Ω) → (TX || RX)

## Behavior
- RX signals state via **current change** (probably pulses of shorting across input supply)
- Aligned (beam): ~20 mA → ~1.0 V across 50Ω
- Blocked: ~8 mA → ~0.4 V across 50Ω
- Δ ≈ 0.5–0.6 V (strong signal)

## TX LED
- Blinking = no lock
- Can be ignored for reuse, e.g. if powering modules separately

## Optics
- Lens belongs on **receiver**
- Housing + alignment matter

## Detection
Measure voltage across 50Ω:
- >0.75 V → locked
- <0.55 V → unlocked
Use ADC or comparator + hysteresis

## Power
- Use 12 V distribution
- Regulate locally:
  - ~9 V (sensor)
  - 5V/3.3V (ESP)

## Restart Checklist
1. Provide ~9 V
2. Include 50Ω resistor
3. Install lens on RX
4. Read voltage with MCU (software debounce/filter)
