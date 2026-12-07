import itertools

import numpy as np
import pytest

from okiri_pron.ctc import (ctc_log_likelihood, ctc_log_likelihood_batch, forced_align, log_softmax)
from helpers import peaky_log_probs


def brute_force(lp, targets, blank=0):
    T, V = lp.shape
    total = -np.inf
    for path in itertools.product(range(V), repeat=T):
        # collapse
        out, prev = [], None
        for p in path:
            if p != prev and p != blank:
                out.append(p)
            prev = p
        if out == list(targets):
            total = np.logaddexp(total, sum(lp[t, p] for t, p in enumerate(path)))
    return total


@pytest.mark.parametrize("targets", [[1], [1, 2], [1, 1], [2, 1, 2]])
def test_forward_matches_brute_force(targets):
    rng = np.random.default_rng(0)
    lp = log_softmax(rng.normal(size=(5, 3)))
    assert ctc_log_likelihood(lp, targets) == pytest.approx(brute_force(lp, targets), abs=1e-9)


def test_batch_matches_single():
    rng = np.random.default_rng(1)
    lp = log_softmax(rng.normal(size=(12, 5)))
    hyps = np.array([[1, 2, 3], [1, 1, 3], [4, 2, 3]])
    batch = ctc_log_likelihood_batch(lp, hyps)
    for h, b in zip(hyps, batch):
        assert b == pytest.approx(ctc_log_likelihood(lp, list(h)), abs=1e-9)


def test_forced_align_finds_spikes():
    ids = [3, 1, 4, 1, 5]
    lp = peaky_log_probs(ids, V=7, frames_per_token=4, lead=2)
    segs, score = forced_align(lp, ids)
    assert [s.token for s in segs] == ids
    assert [s.start for s in segs] == [2 + 4 * k for k in range(5)]
    assert all(s.score > np.log(0.9) for s in segs)
    assert score < 0


def test_forced_align_repeated_tokens_need_blank():
    ids = [2, 2]
    lp = peaky_log_probs(ids, V=4, frames_per_token=2, lead=0, tail=0)
    segs, _ = forced_align(lp, ids)
    assert segs[0].end <= segs[1].start - 1  # a blank separates the repeats


def test_forced_align_too_short_raises():
    lp = log_softmax(np.zeros((2, 4)))
    with pytest.raises(ValueError):
        forced_align(lp, [1, 2, 3])
