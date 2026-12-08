---
type: Model Dossier
title: "Qwen/Qwen4-35B-A3B"
description: "Upstream and artifact evidence for the shared model policy."
timestamp: "2026-12-04T00:00:00Z"
status: started
---

## 1. Upstream evidence

- Upstream repository and immutable revision: `Qwen/Qwen4-35B-A3B`,
  `849378c8db0d4537b7c6731738147378729d8920`.
  [Pinned upstream card](https://huggingface.co/Qwen/Qwen4-35B-A3B/blob/849378c8db0d4537b7c6731738147378729d8920/README.md).
- Upstream repository created: 2026-12-03T02:45:46.000Z (`createdAt`),
  [Hub metadata](https://huggingface.co/api/models/Qwen/Qwen4-35B-A3B),
  observed 2026-12-04. Conversion dates do not renew upstream age.
- Upstream creation or release date: 2026-12-03T02:45:46.000Z (`createdAt`),
  [Hub API](https://huggingface.co/api/models/Qwen/Qwen4-35B-A3B),
  observed 2026-12-04.
- Release date: UNVERIFIED; no dated release announcement is recorded for this
  upstream repository.
- License and restrictions: apache-2.0,
  [Hub metadata](https://huggingface.co/api/models/Qwen/Qwen4-35B-A3B),
  observed 2026-12-04. Additional redistribution restrictions are UNVERIFIED.
- Architecture: mixture-of-experts language model with 35B total parameters
  and 3B active per token, per the upstream repository name; the served
  artifacts add a multi-token-prediction head and a per-layer n-gram table
  shipped as a second GGUF shard. Vision and audio towers are UNVERIFIED.
- Intended task: general chat and instruction following. Task-specific scopes
  published in the upstream card are UNVERIFIED.
- Official versus third-party evidence: upstream metadata, license, and card
  are publisher evidence. The GGUF and MLX conversion evidence below is
  third-party artifact evidence from the artifact publishers.
- Lane rationale: No fallback build remains, so the GPU artifact and the two
  MLX artifacts are admitted together and the MLX 4-bit build is the one bound
  to a router role.
- Role-assigned artifacts: `mlx-community/Qwen4-35B-A3B-oQ4e-mtp`.

## 2. Artifact evidence

[Shared evidence](_shared/runtime-and-evaluation.md)

### unsloth/Qwen4-35B-A3B-GGUF

- [Artifact metadata](https://huggingface.co/api/models/unsloth/Qwen4-35B-A3B-GGUF?blobs=true),
  observed 2026-12-04; artifact repository created 2026-12-03T04:11:31.000Z
  (`createdAt`).
- Artifact repository: `unsloth/Qwen4-35B-A3B-GGUF`.
- Artifact publisher: `unsloth` (`author`).
- Immutable artifact revision: `85a51187d937d87d799be9a10fa30732ee31432c` (`sha`).
  [Pinned files](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/tree/85a51187d937d87d799be9a10fa30732ee31432c).
- Artifact created date: 2026-12-03T04:11:31.000Z (`createdAt`).
- Evidence observed date: 2026-12-04,
  [Hub API](https://huggingface.co/api/models/unsloth/Qwen4-35B-A3B-GGUF?blobs=true).
- Upstream source revision: `Qwen/Qwen4-35B-A3B` at
  `849378c8db0d4537b7c6731738147378729d8920`.
- Quantization recipe: Unsloth dynamic `UD-Q6_K_XL` GGUF quantization; the
  artifact ships the `UD-Q6_K_XL/` quant directory,
  [pinned files](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/tree/85a51187d937d87d799be9a10fa30732ee31432c),
  observed 2026-12-04.
- Calibration provenance: not applicable; the dynamic `UD` quantization derives
  its activation scales at run time and uses no calibration corpus, per the
  pinned artifact quant directory,
  [pinned files](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/tree/85a51187d937d87d799be9a10fa30732ee31432c),
  observed 2026-12-04.
- Filename/shards and bytes:
  - `UD-Q6_K_XL/Qwen4-35B-A3B-UD-Q6_K_XL-00001-of-00002.gguf`: 30450999392
    bytes; LFS sha256 `078773c03d4bbedf5461189204de507bb064c3b6e4cfab6b5b3a24a6d53e7b8d`.
  - `UD-Q6_K_XL/Qwen4-35B-A3B-UD-Q6_K_XL-00002-of-00002.gguf`: 21760487616
    bytes; LFS sha256 `537fac733dd303202d4d13e517fd27eb0726b4e6452a45ae6540fa5db067ba0e`.
- Listed weight total: 52211487008 bytes (48.63 GiB).
- The catalog pins the first shard as the model file; llama.cpp is given that
  shard and loads `-00002-of-00002` itself. The second shard holds the
  per-layer n-gram table and is held in host RAM, not in VRAM.

### mlx-community/Qwen4-35B-A3B-oQ6e-mtp

- [Artifact metadata](https://huggingface.co/api/models/mlx-community/Qwen4-35B-A3B-oQ6e-mtp?blobs=true),
  observed 2026-12-04; artifact repository created 2026-12-04 (`createdAt`).
- Artifact repository: `mlx-community/Qwen4-35B-A3B-oQ6e-mtp`.
- Artifact publisher: `mlx-community` (`author`).
- Immutable artifact revision: `4d0d781bd280aa98bddad170406e1837d10f01ce` (`sha`).
  [Pinned files](https://huggingface.co/mlx-community/Qwen4-35B-A3B-oQ6e-mtp/tree/4d0d781bd280aa98bddad170406e1837d10f01ce).
- Artifact created date: 2026-12-04 (`createdAt`).
- Evidence observed date: 2026-12-04,
  [Hub API](https://huggingface.co/api/models/mlx-community/Qwen4-35B-A3B-oQ6e-mtp?blobs=true).
- Upstream source revision: UNVERIFIED; the converter's source revision for
  this artifact is not recorded, observed 2026-12-04.
- Quantization recipe: `oQ6e` MLX quantization with the multi-token-prediction
  head included, per the artifact repository name and file layout,
  [pinned files](https://huggingface.co/mlx-community/Qwen4-35B-A3B-oQ6e-mtp/tree/4d0d781bd280aa98bddad170406e1837d10f01ce),
  observed 2026-12-04.
- Calibration provenance: not applicable; the `oQ6e` quantization applies no
  calibration corpus,
  [pinned files](https://huggingface.co/mlx-community/Qwen4-35B-A3B-oQ6e-mtp/tree/4d0d781bd280aa98bddad170406e1837d10f01ce),
  observed 2026-12-04.
- Filename/shards and bytes: 48722679396 bytes (45.38 GiB) in the published
  MLX layout.
- The artifact targets 128 GB hosts.

### mlx-community/Qwen4-35B-A3B-oQ4e-mtp

- [Artifact metadata](https://huggingface.co/api/models/mlx-community/Qwen4-35B-A3B-oQ4e-mtp?blobs=true),
  observed 2026-12-04; artifact repository created 2026-12-04 (`createdAt`).
- Artifact repository: `mlx-community/Qwen4-35B-A3B-oQ4e-mtp`.
- Artifact publisher: `mlx-community` (`author`).
- Immutable artifact revision: `1818a053e7a73515b84be7661dd628c4db7e375f` (`sha`).
  [Pinned files](https://huggingface.co/mlx-community/Qwen4-35B-A3B-oQ4e-mtp/tree/1818a053e7a73515b84be7661dd628c4db7e375f).
- Artifact created date: 2026-12-04 (`createdAt`).
- Evidence observed date: 2026-12-04,
  [Hub API](https://huggingface.co/api/models/mlx-community/Qwen4-35B-A3B-oQ4e-mtp?blobs=true).
- Upstream source revision: UNVERIFIED; the converter's source revision for
  this artifact is not recorded, observed 2026-12-04.
- Quantization recipe: `oQ4e` MLX quantization with the multi-token-prediction
  head included, per the artifact repository name and file layout,
  [pinned files](https://huggingface.co/mlx-community/Qwen4-35B-A3B-oQ4e-mtp/tree/1818a053e7a73515b84be7661dd628c4db7e375f),
  observed 2026-12-04.
- Calibration provenance: not applicable; the `oQ4e` quantization applies no
  calibration corpus,
  [pinned files](https://huggingface.co/mlx-community/Qwen4-35B-A3B-oQ4e-mtp/tree/1818a053e7a73515b84be7661dd628c4db7e375f),
  observed 2026-12-04.
- Filename/shards and bytes: 35221034290 bytes (32.80 GiB) in the published
  MLX layout.
- The artifact targets 64 GB hosts.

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

- Runtime: llama.cpp CUDA for the GGUF artifacts, `mlx-vlm` for the MLX
  artifacts. The MLX runtime revision is UNVERIFIED.
- Tagged runtime/container revision: llama.cpp `b12969`, the build used for the
  dated run below, observed 2026-12-04.
- Supported architecture and hardware path: the dated run used one RTX PRO 6000
  96 GB with `-ngl 99` for full offload. The MLX artifacts target Apple
  Silicon hosts, 128 GB for `oQ6e` and 64 GB for `oQ4e`.
- Weights, cache/state, vision, graph/compiler, drafter, and co-resident bytes:
  the second GGUF shard holds the per-layer n-gram table and stays in host RAM
  instead of VRAM. The MLX artifacts include the multi-token-prediction head.
  Key/value cache, graph workspace, and co-resident model bytes are UNVERIFIED.
- Input/output length and concurrency: the catalog serves each build with
  `max_parallel_requests: 1`; the dated run measured a single stream.

## 4. Evaluation and comparison

- Benchmark: llama-bench UD-Q6_K_XL prompt eval, 512-token prompt, RTX PRO 6000 96 GB; score: 2403; date: 2026-12-04;
  source: <https://github.com/dryvist/ansible-proxmox-ai/pull/3146>

- Benchmark: llama-bench UD-Q6_K_XL prompt eval, 4096-token prompt, RTX PRO 6000 96 GB; score: 2366; date: 2026-12-04;
  source: <https://github.com/dryvist/ansible-proxmox-ai/pull/3146>

- Benchmark: llama-bench UD-Q6_K_XL generation, tg128, RTX PRO 6000 96 GB; score: 176; date: 2026-12-04;
  source: <https://github.com/dryvist/ansible-proxmox-ai/pull/3146>

- Benchmark: llama-bench UD-Q4_K_XL prompt eval, 512-token prompt, RTX PRO 6000 96 GB; score: 2641; date: 2026-12-04;
  source: <https://github.com/dryvist/ansible-proxmox-ai/pull/3146>

- Benchmark: llama-bench UD-Q4_K_XL prompt eval, 4096-token prompt, RTX PRO 6000 96 GB; score: 2555; date: 2026-12-04;
  source: <https://github.com/dryvist/ansible-proxmox-ai/pull/3146>

- Benchmark: llama-bench UD-Q4_K_XL generation, tg128, RTX PRO 6000 96 GB; score: 182; date: 2026-12-04;
  source: <https://github.com/dryvist/ansible-proxmox-ai/pull/3146>

Dated run, observed 2026-12-04, recorded with the artifact merge in
dryvist/ansible-proxmox-ai#3146:

- Runtime: llama.cpp `b12969`, CUDA build, one RTX PRO 6000 96 GB.
- Settings: `-ngl 99 -fa 1 -lm none -t 2`, 3 repeats x 2 passes; prompt eval
  at 512 and 4096 token prompt lengths; generation measured as `tg128`.
- UD-Q6_K_XL: prompt eval 2380-2403 t/s at 512 tokens and 2070-2366 t/s at
  4096 tokens; generation 173-176 t/s.
- UD-Q4_K_XL: prompt eval 2641 t/s at 512 tokens and 2555 t/s at 4096 tokens;
  generation 182 t/s.
- These rows measure the UD-Q6_K_XL and UD-Q4_K_XL GGUF builds. The MLX `oQ6e`
  and `oQ4e` artifacts have no dated throughput measurement of their own.
- Upstream scores describe the original checkpoint; quant fidelity, task
  quality, and the served context window remain UNVERIFIED.
- Sampling defaults published for this model: temperature 1.0, top_p 0.95,
  top_k 20, min_p 0.0, presence_penalty 0.0, repetition_penalty 1.0.

- FP8 artifact local measurement, 2026-12-08: `vllm bench serve`, random
  4096 input and 128 output tokens, concurrency 1, 20 prompts: 191.9 tok/s
  output, TTFT p90 173 ms. This is a local run, not a published result; the
  hardware and vLLM version for this run are not recorded here.
- The pinned FP8 card publishes its benchmark results as a chart image only
  (`score.png`), with no numeric table in its text:
  [pinned card](https://huggingface.co/Qwen/Qwen4-35B-A3B-FP8/blob/7e689cc8aa1658cac9c3186dacd502852f312385/README.md).

## 5. Trial status

- Dated promotion decision: 2026-12-04 — Qwen4-35B-A3B is the router's default
  and medium model; no fallback build remains.
- Predeclared acceptance criteria: UNVERIFIED.
- Unresolved fields: MLX runtime qualification and throughput on the target
  Apple Silicon hosts, the served context window, and matched task-level
  quality results against the retired incumbent.
