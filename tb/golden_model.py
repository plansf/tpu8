"""NumPy reference model. Every hardware result is checked against these functions."""

import numpy as np


def matmul_int8(a: np.ndarray, b: np.ndarray) -> np.ndarray:
    """int8 x int8 matrix multiply with int32 accumulation."""
    assert a.dtype == np.int8 and b.dtype == np.int8
    return a.astype(np.int32) @ b.astype(np.int32)


def random_int8(rows: int, cols: int, rng: np.random.Generator) -> np.ndarray:
    """Random int8 matrix covering the full range -128..127."""
    return rng.integers(-128, 128, size=(rows, cols), dtype=np.int8)


if __name__ == "__main__":
    rng = np.random.default_rng(0)
    a = random_int8(4, 4, rng)
    b = random_int8(4, 4, rng)
    print(matmul_int8(a, b))
