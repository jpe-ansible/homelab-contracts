---
type: Model Dossier
title: "Qwen/Qwen4-35B-A3B-FP8"
description: "Artifact evidence for the FP8 safetensors build of the shared Qwen4 upstream."
timestamp: "2026-12-08T00:00:00Z"
status: started
---

## 1. Upstream evidence

- Upstream repository and immutable revision: `Qwen/Qwen4-35B-A3B`,
  `849378c8db0d4537b7c6731738147378729d8920`. The full upstream evidence is in
  [Qwen-Qwen4-35B-A3B.md](Qwen-Qwen4-35B-A3B.md).
- Upstream creation or release date: 2026-12-03T02:45:46.000Z (`createdAt`),
  [Hub API](https://huggingface.co/api/models/Qwen/Qwen4-35B-A3B),
  observed 2026-12-08.
- Official versus third-party evidence: the FP8 artifact is published by the
  upstream publisher, `Qwen`.
- Role-assigned artifacts: none. The catalog entry `qwen4-35b-a3b` serves this
  artifact through vLLM.

## 2. Artifact evidence

[Shared evidence](_shared/runtime-and-evaluation.md)

### Qwen/Qwen4-35B-A3B-FP8

- [Artifact metadata](https://huggingface.co/api/models/Qwen/Qwen4-35B-A3B-FP8/revision/7e689cc8aa1658cac9c3186dacd502852f312385),
  observed 2026-12-08; artifact repository created 2026-12-03T02:46:44.000Z
  (`createdAt`).
- Artifact repository: `Qwen/Qwen4-35B-A3B-FP8`.
- Artifact publisher: `Qwen` (`author`), the upstream publisher.
- Immutable artifact revision: `7e689cc8aa1658cac9c3186dacd502852f312385` (`sha`).
  [Pinned files](https://huggingface.co/Qwen/Qwen4-35B-A3B-FP8/tree/7e689cc8aa1658cac9c3186dacd502852f312385).
- Artifact created date: 2026-12-03T02:46:44.000Z (`createdAt`).
- Evidence observed date: 2026-12-08,
  [Hub API](https://huggingface.co/api/models/Qwen/Qwen4-35B-A3B-FP8/revision/7e689cc8aa1658cac9c3186dacd502852f312385).
- Upstream source revision: not published by converter; the artifact card
  names `base_model` `Qwen/Qwen4-35B-A3B` (`cardData.base_model`),
  [pinned card](https://huggingface.co/Qwen/Qwen4-35B-A3B-FP8/blob/7e689cc8aa1658cac9c3186dacd502852f312385/README.md),
  observed 2026-12-08.
- Quantization recipe: fine-grained FP8 weights (`quant_method` `fp8`,
  `weight_per_tensor` false, `act_per_tensor` false, `weight_block_size`
  [128, 128]), with `activation_scheme` `dynamic`,
  [pinned config](https://huggingface.co/Qwen/Qwen4-35B-A3B-FP8/blob/7e689cc8aa1658cac9c3186dacd502852f312385/config.json),
  observed 2026-12-08.
- Calibration provenance: not applicable; the activation scheme is `dynamic`,
  so activation scales are computed at run time and no calibration corpus is
  used, per the pinned config,
  [pinned config](https://huggingface.co/Qwen/Qwen4-35B-A3B-FP8/blob/7e689cc8aa1658cac9c3186dacd502852f312385/config.json),
  observed 2026-12-08.
- Filename/shards and bytes: 33 safetensors shards,
  `model-00001-of-00033.safetensors` through `model-00033-of-00033.safetensors`,
  with a total repository size of 68323930994 bytes (`usedStorage`), observed
  2026-12-08.
- The catalog pins this revision as the model file. The catalog entry has no
  `gguf` file; vLLM loads the shards from the repository.

## 3. Runtime and memory

- Runtime: vLLM serves the safetensors shards directly. The catalog entry
  carries no GGUF file and no llama.cpp profile.
- Input/output length and concurrency: the catalog serves this artifact with
  `context_window` 524288, `max_output_tokens` 8192, and
  `max_parallel_requests` 20.

## 4. Evaluation and comparison

- Benchmark: local `vllm bench serve` run of this artifact, random 4096 input
  and 128 output tokens, concurrency 1, 20 prompts, output throughput and TTFT
  p90 (173 ms) recorded. The source URL names the measured artifact revision
  and is not a published result; score: 191.9; date: 2026-12-08; source:
  <https://huggingface.co/Qwen/Qwen4-35B-A3B-FP8/tree/7e689cc8aa1658cac9c3186dacd502852f312385>
- The pinned FP8 card publishes its benchmark results as a chart image only
  (`score.png`), with no numeric table in its text:
  [pinned card](https://huggingface.co/Qwen/Qwen4-35B-A3B-FP8/blob/7e689cc8aa1658cac9c3186dacd502852f312385/README.md).
- Sampling defaults published for the upstream model: temperature 1.0, top_p
  0.95, top_k 20, min_p 0.0, presence_penalty 0.0, repetition_penalty 1.0.

## 5. Trial status

- Dated promotion decision: pending; the FP8 build is not yet the router
  default.
- Predeclared acceptance criteria: UNVERIFIED.
