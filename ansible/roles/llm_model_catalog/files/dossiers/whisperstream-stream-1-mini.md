---
type: Model Dossier
title: "whisperstream/stream-1-mini"
description: "Upstream and artifact evidence for the shared model policy."
timestamp: "2026-12-05T00:00:00Z"
status: started
---

## 1. Upstream evidence

- Observed: 2026-12-05. [Hub metadata](https://huggingface.co/api/models/whisperstream/stream-1-mini).
- Upstream repository and immutable revision: `whisperstream/stream-1-mini` at
  `ee30dd90bd346d781d0e420d3c6c23244798e7b9`.
- Upstream creation or release date: 2026-10-19T18:24:47.000Z (`createdAt`),
  [Hub API](https://huggingface.co/api/models/whisperstream/stream-1-mini),
  observed 2026-12-05. This fine-tune release is dated on its own repository.
- Base model: `Qwen/Qwen3-0.6B-Base`.
- License and restrictions: Stream-1 Mini License 1.0: Apache-2.0 plus a
  condition to keep an identification as "Stream-1 Mini" by "Whisperstream".
  Commercial use is permitted.
  [Pinned license](https://huggingface.co/whisperstream/stream-1-mini/blob/ee30dd90bd346d781d0e420d3c6c23244798e7b9/LICENSE).
- Intended task: cleanup of speech-to-text transcripts, English.

## 2. Artifact evidence

### whisperstream/stream-1-mini

- Artifact repository: `whisperstream/stream-1-mini`.
- Artifact publisher: `whisperstream` (`author`).
- Immutable artifact revision: `ee30dd90bd346d781d0e420d3c6c23244798e7b9`.
- Artifact created date: 2026-10-19T18:24:47.000Z (`createdAt`).
- Evidence observed date: 2026-12-05,
  [Hub API](https://huggingface.co/api/models/whisperstream/stream-1-mini?blobs=true).
- Filename/shards and bytes: `stream-1-mini-vocabulary-q4_k_m.gguf`,
  484215648 bytes, SHA256
  `32bef61bdbc98787ac278d96a2aad120a9fc61f588f1f0a4746441e9d6d89ae7`.
- Quantization recipe: GGUF `Q4_K_M`, the publisher's selected inference file,
  [pinned card](https://huggingface.co/whisperstream/stream-1-mini/blob/ee30dd90bd346d781d0e420d3c6c23244798e7b9/README.md).
- Calibration provenance: not applicable; GGUF block quantization with no
  calibration dataset listed on the pinned card.
- Transformation: published by the model maker from its FP32 weights. No
  further conversion by this estate.

## 3. Runtime and memory

- Runtime: `llama.cpp` server (nixpkgs `llama-cpp` 9190). The maker evaluated
  llama.cpp b10537 with one slot.
- Input/output length and concurrency: two request slots of 4096 context each.
  A request that outgrows its slot ends with finish reason `length`.
- Prompt cache: capped at 256 MiB.
- Endpoint behavior and unsupported features: dictionary words placed in the
  system prompt are not applied; ordinals are written as "1st".

## 4. Evaluation and comparison

- Benchmark: Whisperstream delivered cleanup cases for the Q4_K_M file,
  1600 memberships, percent passed; score: 76.0; date: 2026-10-23;
  source: <https://huggingface.co/whisperstream/stream-1-mini/blob/ee30dd90bd346d781d0e420d3c6c23244798e7b9/README.md>
- Result basis: publisher-reported and provisional: 1216 pass, 12 warning, 202
  hard failure, 53 critical failure, 117 unresolved. The date is the pinned
  revision's last modification.
- Secondary, a different test set, revision not stated: the publisher's
  [comparison page](https://whisperstream.io/stream-1-mini-vs-s1-mini) reports
  89.3 percent of 1930 tests passed, against 83.3 percent for Superwhisper
  S1-mini. Observed 2026-12-05.
- Local run on the workstation, 2026-12-05, synthetic-voice dictations passed
  through a speech-to-text model: 21 short inputs, median 0.07 s; a 709-word
  input, 3.1 s; two short requests at once, 0.06 to 0.10 s each. Text output
  matched between llama.cpp 9190 and llama.cpp 1.1.0 on 29 of 29 requests.

## 5. Trial status

- Dated promotion decision: 2026-12-05, chosen for the workstation dictation
  cleanup resident. Not yet deployed.
- Unresolved fields: task-matched comparison on real microphone audio, memory
  budget under the declared runtime after deployment.
