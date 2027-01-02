# Replay of the independence step in the Haar/Fourier rank criterion (L = 1..8).
import numpy as np
for L in range(1,9):
    N=2**L; H=N//2
    odd=[v for v in range(1,N,2)]
    chi=lambda t: np.array([np.exp(-2j*np.pi*v*t/N) for v in odd])
    A=np.array([chi(t) for t in range(H)])           # H x H
    sign_ok=all(np.allclose(chi(t+H),-chi(t)) for t in range(H))
    sv=np.linalg.svd(A,compute_uv=False)
    # exact structure: A = diag(phase) * DFT_H, so A A^* = H * I
    unit=np.allclose(A@A.conj().T, H*np.eye(H))
    print(f"L={L} size={H} rank={np.linalg.matrix_rank(A)} min_sv={sv.min():.4f} AA*=H*I:{unit} antiperiodic:{sign_ok}")
