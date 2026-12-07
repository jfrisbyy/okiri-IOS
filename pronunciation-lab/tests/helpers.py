import numpy as np


def peaky_log_probs(ids, V, blank=0, frames_per_token=4, peak=0.95, lead=3, tail=3, noise=None):
    """Synthetic CTC output: each token is a 1-frame spike followed by blanks."""
    rows = []
    def row(k):
        p = np.full(V, (1 - peak) / (V - 1))
        p[k] = peak
        return p
    for _ in range(lead):
        rows.append(row(blank))
    for t in ids:
        rows.append(row(t))
        for _ in range(frames_per_token - 1):
            rows.append(row(blank))
    for _ in range(tail):
        rows.append(row(blank))
    lp = np.log(np.array(rows))
    if noise is not None:
        lp = lp + noise.normal(0, 0.01, lp.shape)
        lp = lp - np.log(np.exp(lp).sum(1, keepdims=True))
    return lp
