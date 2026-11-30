"""Read an MLX safetensors checkpoint into numpy, exactly (lowbit L1).

MLX's affine layout, as stored by mlx-community checkpoints (measured on Qwen3-0.6B-4bit,
2026-11-03) and by PrismML's 1-bit Bonsai (2026-11-05): `<name>.weight` is U32 [out, in / (32 / bits)],
32 / bits codes per word, code j of a word in bits (bits j) .. (bits (j + 1) - 1) (little end first);
`<name>.scales` and `<name>.biases` are BF16 (mlx-community) or F16 (Bonsai) [out, in/group]; a
weight is w = scale * q + bias with q in 0 .. 2^bits - 1. bf16 and f16 widen to float64 exactly
(their significands fit), so nothing here rounds.
"""
import json
import struct
from pathlib import Path

import numpy as np

DTYPES = {"U32": np.uint32, "U8": np.uint8, "I32": np.int32, "F32": np.float32, "F16": np.float16}


def bf16_to_f64(raw):
    """BF16 bits (uint16) to float64, exact: bf16 is the top half of a float32."""
    return (raw.astype(np.uint32) << 16).view(np.float32).astype(np.float64)


class Checkpoint:
    def __init__(self, snapshot):
        self.dir = Path(snapshot)
        self.config = json.loads((self.dir / "config.json").read_text())
        self.index = {}
        for f in sorted(self.dir.glob("*.safetensors")):
            with f.open("rb") as h:
                (n,) = struct.unpack("<Q", h.read(8))
                header = json.loads(h.read(n))
            for name, meta in header.items():
                if name != "__metadata__":
                    self.index[name] = (f, 8 + n, meta)
        self._maps = {}

    def raw(self, name):
        f, base, meta = self.index[name]
        if f not in self._maps:
            self._maps[f] = np.memmap(f, dtype=np.uint8, mode="r")
        a, b = meta["data_offsets"]
        buf = self._maps[f][base + a: base + b]
        if meta["dtype"] == "BF16":
            return buf.view(np.uint16).reshape(meta["shape"])
        return buf.view(DTYPES[meta["dtype"]]).reshape(meta["shape"])

    def small(self, name):
        """A bf16 or f16 tensor (a norm weight, a scale) as float64, exactly (both significands fit)."""
        raw = np.asarray(self.raw(name))
        if self.index[name][2]["dtype"] == "BF16":
            return bf16_to_f64(raw)
        return raw.astype(np.float64)

    def vector(self, name):
        """A bf16 or f16 vector (a norm weight) as float64."""
        return self.small(name)

    @property
    def bits(self):
        """The checkpoint's code width (4 for mlx-community's, 1 for Bonsai's), from config.json."""
        q = self.config.get("quantization") or self.config.get("quantization_config") or {"bits": 4}
        return int(q["bits"])

    def quantized(self, prefix):
        """(codes uint8 [out, in], scales f64 [out, groups], biases f64 [out, groups], group size).
        A U32 word holds 32 / bits codes, code j in bits (bits j) .. (bits (j + 1) - 1), little end first."""
        packed = np.asarray(self.raw(prefix + ".weight"))
        out, words = packed.shape
        b = self.bits
        per = 32 // b
        codes = np.empty((out, words * per), dtype=np.uint8)
        for j in range(per):
            codes[:, j::per] = (packed >> (b * j)) & ((1 << b) - 1)
        scales = self.small(prefix + ".scales")
        biases = self.small(prefix + ".biases")
        group = codes.shape[1] // scales.shape[1]
        return codes, scales, biases, group
