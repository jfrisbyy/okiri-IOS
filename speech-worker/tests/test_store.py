import pytest

from okiri_speech.store import Store, StoreError, split_for


@pytest.fixture
def store(tmp_path):
    s = Store(tmp_path / "db.sqlite3", tmp_path / "audio", heldout_fraction=0.1)
    yield s
    s.close()


def clip(store, **kw):
    args = dict(lang="ln", audio=b"RIFF....fake", duration_s=2.0, sample_rate=16000,
                source_kind="learner_speech", licence="okiri-consent-v1", consent_scope="training")
    args.update(kw)
    return store.add_clip(**args)


SEGS = [{"start": 0.0, "end": 2.0, "words": [
    {"text": "mbote", "start": 0.0, "end": 0.5, "source": "heard"},
    {"text": "na", "start": 0.6, "end": 0.8, "source": "heard"},
    {"text": "yo", "start": 0.9, "end": 1.2, "source": "heard"}]}]


def test_audio_is_content_addressed_and_deduplicated(store):
    a = clip(store)
    b = clip(store)
    ca, cb = store.get_clip(a), store.get_clip(b)
    assert ca["audio_sha256"] == cb["audio_sha256"]
    assert store.audio_path(ca["audio_sha256"]).read_bytes() == b"RIFF....fake"


def test_clip_requires_licence_and_valid_enums(store):
    with pytest.raises(StoreError):
        clip(store, licence="")
    with pytest.raises(StoreError):
        clip(store, consent_scope="maybe")
    with pytest.raises(StoreError):
        clip(store, source_kind="scraped")


def test_split_is_deterministic_and_speaker_disjoint():
    assert split_for("abc", 0.1) == split_for("abc", 0.1)
    fr = [split_for(f"clip-{i}", 0.1) for i in range(2000)]
    assert 0.07 < fr.count("heldout") / 2000 < 0.13
    assert len({split_for(f"c{i}", 0.5, speaker_ref="spk1") for i in range(50)}) == 1


def test_captions_versioned_and_training_text_priority(store):
    c = clip(store)
    cap1 = store.add_caption(c, kind="asr", text="mbote na yo", heard_text="mbote na yo",
                             segments=SEGS, model="mms:lin", model_licence="CC-BY-NC-4.0")
    assert store.training_text(c) == ("mbote na yo", "asr")
    # LLM correction: proposed only, and cannot be self-accepted
    with pytest.raises(StoreError):
        store.add_correction(c, cap1, start_s=0.55, end_s=0.85, heard_text="na",
                             corrected_text="ya", corrector_kind="llm", status="accepted")
    llm = store.add_correction(c, cap1, start_s=0.55, end_s=0.85, heard_text="na",
                               corrected_text="ya", corrector_kind="llm", corrector_ref="m")
    assert store.training_text(c) == ("mbote na yo", "asr")
    store.review_correction(llm, "accepted", reviewer_ref="rev1")
    assert store.training_text(c) == ("mbote ya yo", "corrected")
    store.add_caption(c, kind="human", text="Mbote na yo!", heard_text="Mbote na yo!", segments=[])
    assert store.training_text(c) == ("Mbote na yo!", "human")
    assert [x["version"] for x in store.captions(c)] == [1, 2]


def test_correction_must_match_clip(store):
    a, b = clip(store), clip(store)
    cap = store.add_caption(a, kind="asr", text="x", heard_text="x", segments=[])
    with pytest.raises(StoreError):
        store.add_correction(b, cap, start_s=0, end_s=1, heard_text="x", corrected_text="y",
                             corrector_kind="learner")


def test_export_respects_consent_quality_and_split(store):
    ids = []
    for i in range(40):
        cid = clip(store, consent_scope="training" if i % 2 == 0 else "service_only",
                   audio=f"a{i}".encode())
        store.add_caption(cid, kind="human" if i % 4 == 0 else "asr", text=f"t{i}",
                          heard_text=f"t{i}", segments=[])
        ids.append(cid)
    train = store.export_manifest("ln", "train")
    held = store.export_manifest("ln", "heldout")
    got = {r["clip_id"] for r in train + held}
    expected = {ids[i] for i in range(40) if i % 4 == 0}
    assert got == expected
    assert not {r["clip_id"] for r in train} & {r["clip_id"] for r in held}
    assert all(r["licence"] and r["quality"] == "human" for r in train + held)
    with_asr = store.export_manifest("ln", "train", qualities=("human", "asr"))
    assert len(with_asr) >= len(train)


def test_delete_removes_audio_and_excludes_from_export(store):
    c = clip(store, audio=b"unique")
    store.add_caption(c, kind="human", text="t", heard_text="t", segments=[])
    path = store.audio_path(store.get_clip(c)["audio_sha256"])
    store.delete_clip(c)
    assert not path.exists()
    assert store.get_clip(c) is None
    assert store.export_manifest("ln", "train") == [] and store.export_manifest("ln", "heldout") == []


def test_jobs_roundtrip(store):
    j = store.create_job("caption", "ln", {"audio_url": "https://x"})
    assert store.get_job(j)["status"] == "queued"
    store.update_job(j, "done", result={"text": "mbote"})
    job = store.get_job(j)
    assert job["status"] == "done" and job["result"]["text"] == "mbote"


def test_job_result_is_handed_over_once_then_nulled(store):
    j = store.create_job("caption", "ln", {"filename": "chunk.m4a", "source_ref": "x"})
    queued = store.deliver_job(j)
    assert queued["status"] == "queued" and queued["delivered"] is False
    store.update_job(j, "running")
    assert store.deliver_job(j)["delivered"] is False
    store.update_job(j, "done", result={"text": "mbote", "segments": []})
    first = store.deliver_job(j)
    assert first["result"]["text"] == "mbote" and first["delivered"] is True
    row = store.get_job(j)
    assert row["result"] is None and row["input"] == {} and row["delivered_at"] is not None
    again = store.deliver_job(j)
    assert again["status"] == "done" and again["result"] is None and again["delivered"] is True
    raw = store._exec("select result, input from jobs where id = ?", (j,)).fetchone()
    assert raw["result"] is None and raw["input"] == "{}"
    assert store.deliver_job("no-such-job") is None


def test_failed_job_is_also_cleared_on_delivery(store):
    j = store.create_job("caption", "ln", {"audio_url": "https://x"})
    store.update_job(j, "failed", error="AudioError: bad")
    assert store.deliver_job(j)["error"] == "AudioError: bad"
    assert store.get_job(j)["input"] == {} and store.get_job(j)["delivered_at"] is not None


def test_prune_deletes_every_job_row_past_the_retention(store):
    old_done = store.create_job("caption", "ln", {})
    store.update_job(old_done, "done", result={"text": "mbote"})
    old_stuck = store.create_job("caption", "ln", {})
    fresh = store.create_job("caption", "ln", {})
    t0 = store.get_job(old_done)["created_at"]
    store._exec("update jobs set created_at = ? where id in (?, ?)", (t0 - 25 * 3600, old_done, old_stuck))
    assert store.prune_jobs(24 * 3600) == 2
    assert store.get_job(old_done) is None and store.get_job(old_stuck) is None
    assert store.get_job(fresh) is not None
    assert store.prune_jobs(24 * 3600) == 0


def test_old_database_gains_delivered_at(tmp_path):
    import sqlite3
    db = sqlite3.connect(tmp_path / "old.sqlite3")
    db.executescript("""create table jobs (id text primary key, kind text not null, status text not null,
        lang text, input text not null default '{}', result text, error text,
        created_at real not null, updated_at real not null);
        insert into jobs values ('j1','caption','done','ln','{}','{"text":"x"}',null,1,1);""")
    db.commit()
    db.close()
    s = Store(tmp_path / "old.sqlite3", tmp_path / "audio")
    assert s.deliver_job("j1")["result"] == {"text": "x"}
    assert s.get_job("j1")["result"] is None
    s.close()


def test_bad_hash_path_rejected(store):
    with pytest.raises(StoreError):
        store.audio_path("../../etc/passwd")
