# Architecture

```mermaid
flowchart LR
    A["Symbols, message and noise"] --> B["Modulation and coherent reception"] --> C["BER, spectrum and capacity"]
```

Requires GNU Octave, NumPy and Matplotlib. The binary signals use 16 samples per symbol and share a seeded noise realization. The capacity calculation models a 3 kHz ideal AWGN channel.
