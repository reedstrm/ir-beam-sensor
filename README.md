# Reusing Genie IR T-Beam Sensors as a Break-Beam Detector

This project shows how to reuse a pair of **Genie Safe-T-Beam garage door sensors** as a general-purpose infrared break-beam detector, integrated with **ESPHome** and Home Assistant.

The repository includes a **working ESPHome YAML configuration** that provides both raw analog readings and a thresholded binary sensor.

---

## Overview

Genie T-Beam sensors are a two-wire system:

- **Transmitter (TX)**: emits modulated IR
- **Receiver (RX)**: detects beam and changes current draw

Instead of decoding the original signaling protocol, this project uses a simpler approach:

👉 Measure the **current difference** via a shunt resistor.

---

## Electrical Approach

### Wiring

```
+9V ────────────────+── TX
                    |
                    +── RX
                    |
                   GND
```

### Current Sensing (Final Design)

```
+9V ── TX || RX ── 100Ω ── GND
                     |
                     +── 10k ── A0 (ESP8266)
                           |
                          1µF
                           |
                          GND
```

---

## Measured Behavior

| State     | Voltage |
|----------|--------|
| Beam OK  | ~1.1 – 1.3 V |
| Blocked  | ~0.28 – 0.32 V |

---

## Signal Conditioning

- 100 Ω low-side shunt
- 10k series resistor to ADC
- 1 µF ceramic capacitor to ground

This produces a **clean, stable analog signal**.

---

## ESPHome Integration

The repo includes a complete ESPHome configuration that provides:

- Raw voltage sensor (for alignment/debugging)
- Adjustable threshold (via API / Home Assistant)
- Binary sensor (beam blocked / clear)

Typical threshold:
- ~0.7–0.8 V

---

## Optics

- Lens belongs on **receiver**
- Proper alignment required
- Shield from direct sunlight

---

## Power

- Best at **8–10 V**
- ESP8266 powered separately (buck converter)

---

## Why This Works

The original system uses pulse signaling, but:

- Average current differs significantly
- Produces large DC voltage difference
- Much easier to use than decoding pulses

---

## Limitations

- Not safety-rated
- Requires alignment
- Performance depends on environment

---

## License

MIT
