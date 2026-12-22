---
type: Model Dossier
title: "Nanbeige/Nanbeige4.3-3B-GGUF"
description: "Upstream and artifact evidence for the shared model policy."
timestamp: "2026-12-22T00:00:00Z"
status: started
---

## 1. Upstream evidence

- Evidence observed date: 2026-12-22 for the sources below.
- Upstream repository and immutable revision: `Nanbeige/Nanbeige4.3-3B`,
  `2840e39d4ab71e0b7fc34c9ee2b3acfcae134a12` (`sha`),
  [Upstream
  metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B), observed
  2026-12-22.
- Upstream creation or release date: 2026-12-08T01:40:01.000Z (`createdAt`),
  [Upstream
  metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B), observed
  2026-12-22.
  Conversion dates do not renew upstream age.
- Release date: UNVERIFIED independently of repository creation.
- License and restrictions: both repositories declare `apache-2.0`; additional
  restrictions are UNVERIFIED.
  [Upstream metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B);
  [GGUF
  metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B-GGUF?blobs=true),
  observed 2026-12-22.
- Architecture: `NanbeigeForCausalLM` upstream; the GGUF metadata reports `nanbeige`.
  [Upstream metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B);
  [GGUF
  metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B-GGUF?blobs=true),
  observed 2026-12-22.
- Parameter count: 4,169,800,704, observed 2026-12-22.
  [Upstream metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B).
- Intended task: text model for coding and tool use.
  [Upstream model card](https://huggingface.co/Nanbeige/Nanbeige4.3-3B/blob/2840e39d4ab71e0b7fc34c9ee2b3acfcae134a12/README.md).
- Official versus third-party evidence: `Nanbeige` publishes both the upstream
  weights and
  the GGUF files.
  [GGUF model page](https://huggingface.co/Nanbeige/Nanbeige4.3-3B-GGUF),
  observed 2026-12-22.
- Lane rationale: UNVERIFIED.

## 2. Artifact evidence

### Nanbeige/Nanbeige4.3-3B-GGUF

- Artifact repository: `Nanbeige/Nanbeige4.3-3B-GGUF`.
  [GGUF metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B-GGUF?blobs=true).
- Artifact publisher: `Nanbeige` (`author` in Hub metadata).
  [GGUF metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B-GGUF?blobs=true).
- Immutable artifact revision: `fe50591c889c2beeb957f0bc39a9bec23783846f` (`sha`).
  [Pinned files](https://huggingface.co/Nanbeige/Nanbeige4.3-3B-GGUF/tree/fe50591c889c2beeb957f0bc39a9bec23783846f).
- Artifact created date: 2026-12-08T01:37:23.000Z (`createdAt`),
  [GGUF metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B-GGUF?blobs=true),
  observed 2026-12-22.
- Evidence observed date: 2026-12-22,
  [GGUF metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B-GGUF?blobs=true).
- Filename/shards and bytes, from the observed artifact revision:
  - `Nanbeige4.3-3B-Q6_K.gguf`: 3722832480 bytes (selected).
  [GGUF metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B-GGUF?blobs=true).
- Upstream source revision: not published by the converter. The same publisher
  holds `Nanbeige/Nanbeige4.3-3B`.
  [GGUF
  metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B-GGUF?blobs=true),
  observed 2026-12-22.
- Quantization recipe: Q6_K, as named by the selected file. The exact command is
  not
  reported.
  [GGUF model page](https://huggingface.co/Nanbeige/Nanbeige4.3-3B-GGUF),
  observed 2026-12-22.
- Calibration provenance: not reported in the GGUF model page, observed 2026-12-22.
  [GGUF model page](https://huggingface.co/Nanbeige/Nanbeige4.3-3B-GGUF).
- Transformation: GGUF conversion by the publisher; other transformations are
  UNVERIFIED.
  [GGUF model page](https://huggingface.co/Nanbeige/Nanbeige4.3-3B-GGUF),
  observed 2026-12-22.

## 3. Runtime and memory

- Tagged runtime/container revision: UNVERIFIED.
- Supported architecture and hardware path: UNVERIFIED.
- Precision kernels: UNVERIFIED.
- Tokenizer/chat template: UNVERIFIED.
- Reasoning and tool parsers: UNVERIFIED.
- Endpoint behavior and unsupported features: UNVERIFIED.
- Weights, cache/state, vision, graph/compiler, drafter, and co-resident bytes:
  the selected file is 3722832480 bytes; all other allocations are UNVERIFIED.
  [GGUF metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B-GGUF?blobs=true).
- Input/output length and concurrency: the catalog's 65536-token window,
  16384-token output limit and 4 parallel requests are planned settings, not
  measured limits. What fits in memory is UNVERIFIED.
- Analytical estimate and assumptions: UNVERIFIED.
- Comparable published peak: UNVERIFIED.

## 4. Evaluation and comparison

- Benchmark: Terminal-Bench 2.1, upstream; score: 68.57; date: 2026-12-22;
  source: <https://huggingface.co/Nanbeige/Nanbeige4.3-3B/blob/2840e39d4ab71e0b7fc34c9ee2b3acfcae134a12/README.md>
- Benchmark date basis: source observation on 2026-12-22. This is the upstream
  result, not a measured result for the selected GGUF artifact.
- Applicable use cases: coding and tool use.
  [Upstream model card](https://huggingface.co/Nanbeige/Nanbeige4.3-3B/blob/2840e39d4ab71e0b7fc34c9ee2b3acfcae134a12/README.md).
- Dated task-matched benchmarks and versions: the upstream result above;
  artifact-specific results are UNVERIFIED.
- Settings, scaffold, and reasoning budget: UNVERIFIED.
- Quant fidelity: UNVERIFIED.
- Candidate/incumbent comparison: UNVERIFIED.
- Expected results: UNVERIFIED.

## 5. Trial status

- Dated promotion decision: 2026-12-22. The policy record uses the upstream
  repository's 2026-12-08 `createdAt` (14 days old on this date), within
  `max_age_days: 365`.
  [Policy](https://github.com/jpe-ansible/homelab-contracts/blob/main/ansible/roles/llm_model_catalog/files/model-policy.json);
  [Upstream metadata](https://huggingface.co/api/models/Nanbeige/Nanbeige4.3-3B).
- Predeclared acceptance criteria: UNVERIFIED.
- Unresolved fields: independent release date; quantization command; calibration
  provenance;
  tagged runtime; runtime allocations; artifact-specific evaluation and comparison.
