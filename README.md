# CommWave

Modulation, Noise and Channel Capacity Lab. A seeded GNU Octave channel experiment compared coherent ASK and BPSK over 32,768 symbols per SNR point.

![Generated Communications result](examples/channel.png)

[Architecture](docs/ARCHITECTURE.md) · [Curriculum](docs/SYLLABUS_MAPPING.md) · [Evidence](docs/TEST_EVIDENCE.md) · [Status](STATUS.md)

## Reproduce

Requires GNU Octave, NumPy and Matplotlib. The binary signals use 16 samples per symbol and share a seeded noise realization. The capacity calculation models a 3 kHz ideal AWGN channel.

```powershell
py scripts/verify.py
```

Use `python3 scripts/verify.py` on other platforms.

## Results and scope

- At −14 dB sample SNR, the receivers recorded 9,312 ASK errors and 6,875 BPSK errors. Both noiseless receivers recovered every bit.

Synthetic baseband/passband calculations. Sample SNR differs from Eb/N0. No RF hardware measurements.
