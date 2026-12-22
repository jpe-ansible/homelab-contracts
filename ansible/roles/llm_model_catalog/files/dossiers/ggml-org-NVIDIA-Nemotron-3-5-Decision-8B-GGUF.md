---
type: Model Dossier
title: "ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF"
description: "Upstream and artifact evidence for the shared model policy."
timestamp: "2026-12-22T00:00:00Z"
status: started
---

## 1. Upstream evidence

- Evidence observed date: 2026-12-22 for the sources below.
- Upstream repository and immutable revision: `nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16`,
  `cb83b363e8cbef0b2345a5f656eee0c5fc820146` (`sha`),
  [Upstream
  metadata](https://huggingface.co/api/models/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16),
  observed 2026-12-22.
- Upstream creation or release date: 2026-11-06T09:46:49.000Z (`createdAt`),
  [Upstream
  metadata](https://huggingface.co/api/models/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16),
  observed 2026-12-22.
  Conversion dates do not renew upstream age.
- Release date: 2026-12-15, stated by the upstream card.
  [Upstream model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16/blob/cb83b363e8cbef0b2345a5f656eee0c5fc820146/README.md),
  observed 2026-12-22.
- License and restrictions: upstream metadata declares `openmdw-1.1`; the GGUF
  repository metadata declares `apache-2.0`. Which one governs the GGUF files is
  UNVERIFIED. The policy record covers self-hosted use only. Redistributing the
  files needs this question settled first.
  [Upstream metadata](https://huggingface.co/api/models/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16);
  [GGUF
  metadata](https://huggingface.co/api/models/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF?blobs=true),
  observed 2026-12-22.
- Architecture: `NemotronForDecision` upstream; the GGUF metadata reports `mistral3`.
  [Upstream metadata](https://huggingface.co/api/models/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16);
  [GGUF
  metadata](https://huggingface.co/api/models/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF?blobs=true),
  observed 2026-12-22.
- Parameter count: 8,489,553,920, observed 2026-12-22.
  [Upstream metadata](https://huggingface.co/api/models/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16).
- Intended task: decision model that answers typed questions about a given text.
  [Upstream model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16/blob/cb83b363e8cbef0b2345a5f656eee0c5fc820146/README.md).
- Official versus third-party evidence: `nvidia` publishes the upstream weights;
  `ggml-org`
  publishes the GGUF conversion.
  [GGUF model
  page](https://huggingface.co/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF),
  observed 2026-12-22.
- Lane rationale: UNVERIFIED.

## 2. Artifact evidence

### ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF

- Artifact repository: `ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF`.
  [GGUF metadata](https://huggingface.co/api/models/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF?blobs=true).
- Artifact publisher: `ggml-org` (`author` in Hub metadata).
  [GGUF metadata](https://huggingface.co/api/models/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF?blobs=true).
- Immutable artifact revision: `be8a762f2ec4572a4e1498fd080c122e4cdbda04` (`sha`).
  [Pinned files](https://huggingface.co/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF/tree/be8a762f2ec4572a4e1498fd080c122e4cdbda04).
- Artifact created date: 2026-12-19T14:59:07.000Z (`createdAt`),
  [GGUF metadata](https://huggingface.co/api/models/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF?blobs=true),
  observed 2026-12-22.
- Evidence observed date: 2026-12-22,
  [GGUF metadata](https://huggingface.co/api/models/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF?blobs=true).
- Filename/shards and bytes, from the observed artifact revision:
  - `NVIDIA-Nemotron-3.5-Decision-8B-NVFP4.gguf`: 6595187616 bytes, SHA-256
    `931c41844ee0fc9bf2067c4e68ce1df56079ba695672312f1f0d2a7460b4db1a` (selected).
  - `NVIDIA-Nemotron-3.5-Decision-8B-Q8_0.gguf`: 9028879648 bytes, SHA-256
    `610d8cde5ddcd3f9440e69b332f6312fc96ae50e1d1b03da2874979a6b8b99d2`.
  [GGUF metadata](https://huggingface.co/api/models/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF?blobs=true).
- Upstream source revision: not published by the converter. Hub `base_model`
  names `nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16`.
  [GGUF
  metadata](https://huggingface.co/api/models/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF?blobs=true),
  observed 2026-12-22.
- Quantization recipe: NVFP4, as named by the selected file; the GGUF page also
  lists `nvidia/NVIDIA-Nemotron-3.5-Decision-8B-NVFP4` as a source model.
  [GGUF model
  page](https://huggingface.co/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF),
  observed 2026-12-22.
- Calibration provenance: not reported in the GGUF model page, observed 2026-12-22.
  [GGUF model page](https://huggingface.co/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF).
- Transformation: the GGUF page reports automatic conversion with
  <https://github.com/ggml-org/convert>.
  [GGUF model
  page](https://huggingface.co/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF),
  observed 2026-12-22.

## 3. Runtime and memory

- Tagged runtime/container revision: llama.cpp b13368 documents the decision
  endpoint. [Server documentation](https://github.com/ggml-org/llama.cpp/blob/b13368/tools/server/README.md).
- Supported architecture and hardware path: UNVERIFIED.
- Precision kernels: UNVERIFIED.
- Tokenizer/chat template: UNVERIFIED.
- Reasoning and tool parsers: UNVERIFIED.
- Endpoint behavior and unsupported features: answers only on `/v1/systemone`.
  It is not a chat model, so a chat route must not offer it.
  [Support change](https://github.com/ggml-org/llama.cpp/pull/29818);
  [server documentation](https://github.com/ggml-org/llama.cpp/blob/b13368/tools/server/README.md).
- Weights, cache/state, vision, graph/compiler, drafter, and co-resident bytes:
  the selected file is 6595187616 bytes; all other allocations are UNVERIFIED.
  [GGUF metadata](https://huggingface.co/api/models/ggml-org/NVIDIA-Nemotron-3.5-Decision-8B-GGUF?blobs=true).
- Input/output length and concurrency: the catalog's 16384-token window,
  64-token output limit and 4 parallel requests are planned settings, not
  measured limits. What fits in memory is UNVERIFIED.
- Analytical estimate and assumptions: UNVERIFIED.
- Comparable published peak: UNVERIFIED.

## 4. Evaluation and comparison

- Benchmark: Artificial Analysis Decision Index v2.1, upstream; score: 66; date:
  2026-12-22;
  source: <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16/blob/cb83b363e8cbef0b2345a5f656eee0c5fc820146/README.md>
- Benchmark date basis: source observation on 2026-12-22. This is the upstream
  result, not a measured result for the selected GGUF artifact.
- Applicable use cases: choosing one of several stated options, or a score, for
  a given text.
  [Upstream model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16/blob/cb83b363e8cbef0b2345a5f656eee0c5fc820146/README.md).
- Dated task-matched benchmarks and versions: the upstream result above;
  artifact-specific results are UNVERIFIED.
- Settings, scaffold, and reasoning budget: UNVERIFIED.
- Quant fidelity: UNVERIFIED.
- Candidate/incumbent comparison: UNVERIFIED.
- Expected results: UNVERIFIED.

## 5. Trial status

- Dated promotion decision: 2026-12-22. The policy record uses the upstream
  repository's 2026-11-06 `createdAt` (46 days old on this date), within
  `max_age_days: 365`.
  [Policy](https://github.com/jpe-ansible/homelab-contracts/blob/main/ansible/roles/llm_model_catalog/files/model-policy.json);
  [Upstream metadata](https://huggingface.co/api/models/nvidia/NVIDIA-Nemotron-3.5-Decision-8B-BF16).
- Predeclared acceptance criteria: UNVERIFIED.
- Unresolved fields: license of the GGUF files; calibration provenance;
  converter source
  revision; runtime allocations; artifact-specific evaluation and comparison.
