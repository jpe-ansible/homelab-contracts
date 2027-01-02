# Changelog

All notable changes to this project will be documented in this file.

This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
Releases are managed automatically by [release-please](https://github.com/googleapis/release-please).

## [5.121.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.121.1...v5.121.2) (2027-01-02)


### Bug Fixes

* **inventory_resolve:** let a caller skip the KV base inventory ([#645](https://github.com/jpe-ansible/homelab-contracts/issues/645)) ([5bd4cb5](https://github.com/jpe-ansible/homelab-contracts/commit/5bd4cb50e3096c823649ff6173477ab8307049be))

## [5.121.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.121.0...v5.121.1) (2027-01-02)


### Bug Fixes

* **openbao_secrets:** read each domain in fewer tasks ([#636](https://github.com/jpe-ansible/homelab-contracts/issues/636)) ([d82a5cd](https://github.com/jpe-ansible/homelab-contracts/commit/d82a5cd6bd44df4ccd936cc7614d0a4350d9c7fb))

## [5.121.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.120.4...v5.121.0) (2027-01-02)


### Features

* **llm_model_catalog:** name the two subscription models ([#631](https://github.com/jpe-ansible/homelab-contracts/issues/631)) ([5a4edc9](https://github.com/jpe-ansible/homelab-contracts/commit/5a4edc9ade72ce281f12a1b4f90cbcbef9d85e94))


### Bug Fixes

* **inventory_resolve:** report no change for the known hosts of a run ([#642](https://github.com/jpe-ansible/homelab-contracts/issues/642)) ([ad63e12](https://github.com/jpe-ansible/homelab-contracts/commit/ad63e12b8425c0e107652a178e56d73a697c0f53))

## [5.120.4](https://github.com/jpe-ansible/homelab-contracts/compare/v5.120.3...v5.120.4) (2027-01-02)


### Bug Fixes

* **llm_model_catalog:** leave the time limit of two small models to the router ([#638](https://github.com/jpe-ansible/homelab-contracts/issues/638)) ([bb8b494](https://github.com/jpe-ansible/homelab-contracts/commit/bb8b494acd3f03de30b1d39093531954c7d2c063))

## [5.120.3](https://github.com/jpe-ansible/homelab-contracts/compare/v5.120.2...v5.120.3) (2027-01-02)


### Bug Fixes

* **semaphore-run:** read the log as text in blocks ([#637](https://github.com/jpe-ansible/homelab-contracts/issues/637)) ([74db362](https://github.com/jpe-ansible/homelab-contracts/commit/74db3625eb1970b0dcea2c21b8e7f4b58969d05e))

## [5.120.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.120.1...v5.120.2) (2027-01-02)


### Bug Fixes

* **llm_model_catalog:** leave the time limit of two served models to their class ([#634](https://github.com/jpe-ansible/homelab-contracts/issues/634)) ([238e05d](https://github.com/jpe-ansible/homelab-contracts/commit/238e05daad684222618b9580b8f1c678f4a10aa4))

## [5.120.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.120.0...v5.120.1) (2027-01-01)


### Performance Improvements

* **openbao_secrets:** seed a secret in fewer steps ([#632](https://github.com/jpe-ansible/homelab-contracts/issues/632)) ([24e7112](https://github.com/jpe-ansible/homelab-contracts/commit/24e7112e04e872d4b0ee3c749d8ce4946cecd611))

## [5.120.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.119.0...v5.120.0) (2026-12-30)


### Features

* **agent_callers:** register jarvis as a trusted caller ([#629](https://github.com/jpe-ansible/homelab-contracts/issues/629)) ([477717c](https://github.com/jpe-ansible/homelab-contracts/commit/477717c22d12930daa74411353015b21d8e8256f))

## [5.119.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.118.3...v5.119.0) (2026-12-29)


### Features

* **cribl_edge:** mask credentials in every Splunk output ([#626](https://github.com/jpe-ansible/homelab-contracts/issues/626)) ([f09627b](https://github.com/jpe-ansible/homelab-contracts/commit/f09627bfc3b12fe95656cf803386e45533c3de59))

## [5.118.3](https://github.com/jpe-ansible/homelab-contracts/compare/v5.118.2...v5.118.3) (2026-12-29)


### Bug Fixes

* **llm_model_catalog:** admit 20 parallel requests for the main GPU model ([#623](https://github.com/jpe-ansible/homelab-contracts/issues/623)) ([34d9705](https://github.com/jpe-ansible/homelab-contracts/commit/34d9705cac51874ca641d1562cb08bf8231964b3))

## [5.118.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.118.1...v5.118.2) (2026-12-28)


### Bug Fixes

* **openbao_secrets:** stop the health probe at the first usable address ([#621](https://github.com/jpe-ansible/homelab-contracts/issues/621)) ([0146b40](https://github.com/jpe-ansible/homelab-contracts/commit/0146b403ebed21e6fae13ff17613cce823f7e51c))

## [5.118.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.118.0...v5.118.1) (2026-12-28)


### Performance Improvements

* **openbao_secrets:** include the failure and revoke steps only when needed ([#619](https://github.com/jpe-ansible/homelab-contracts/issues/619)) ([de68f57](https://github.com/jpe-ansible/homelab-contracts/commit/de68f5742c78419d2ceb7e7014f326638716b1c4))

## [5.118.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.117.1...v5.118.0) (2026-12-28)


### Features

* **deployment-json:** refuse a larger OS disk for an existing guest ([#614](https://github.com/jpe-ansible/homelab-contracts/issues/614)) ([cd2e0c9](https://github.com/jpe-ansible/homelab-contracts/commit/cd2e0c96f60c297fd7571993f8b0e140fe74a6fd))

## [5.117.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.117.0...v5.117.1) (2026-12-28)


### Bug Fixes

* **inventory_resolve:** read downloaded tier files by their loop variable ([#612](https://github.com/jpe-ansible/homelab-contracts/issues/612)) ([b69f569](https://github.com/jpe-ansible/homelab-contracts/commit/b69f5690b491115edf7f7445016d9dbfc3aea648))

## [5.117.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.116.1...v5.117.0) (2026-12-27)


### Features

* **llm_model_catalog:** add claude-opus-5-5 ([#610](https://github.com/jpe-ansible/homelab-contracts/issues/610)) ([1f80cc9](https://github.com/jpe-ansible/homelab-contracts/commit/1f80cc990c1b56d6c43b7db3ec4716792d58f4ce))

## [5.116.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.116.0...v5.116.1) (2026-12-27)


### Bug Fixes

* **inventory_resolve:** merge tier guests with a KV base ([#608](https://github.com/jpe-ansible/homelab-contracts/issues/608)) ([bef5207](https://github.com/jpe-ansible/homelab-contracts/commit/bef5207254623356147fc490d12d3d09cd002d05))

## [5.116.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.115.3...v5.116.0) (2026-12-27)


### Features

* **cribl_edge:** manage the admin password ([#606](https://github.com/jpe-ansible/homelab-contracts/issues/606)) ([e06301a](https://github.com/jpe-ansible/homelab-contracts/commit/e06301a7d1a75dc6175b0d08e0d690a80a7b6c7f))

## [5.115.3](https://github.com/jpe-ansible/homelab-contracts/compare/v5.115.2...v5.115.3) (2026-12-26)


### Bug Fixes

* **cribl_edge:** pass the regex group in the version assert ([#603](https://github.com/jpe-ansible/homelab-contracts/issues/603)) ([47f14ee](https://github.com/jpe-ansible/homelab-contracts/commit/47f14ee5d9127c6e8ff905a3a38b75de4784764a))

## [5.115.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.115.1...v5.115.2) (2026-12-26)


### Bug Fixes

* **cribl_edge:** upgrade passes in check mode ([#601](https://github.com/jpe-ansible/homelab-contracts/issues/601)) ([60c9bc3](https://github.com/jpe-ansible/homelab-contracts/commit/60c9bc3510a14a7420ea8754ce4e9e0ef5366bf4))

## [5.115.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.115.0...v5.115.1) (2026-12-26)


### Bug Fixes

* **agent_callers:** give the Pepper caller a gateway key ([#599](https://github.com/jpe-ansible/homelab-contracts/issues/599)) ([d122c75](https://github.com/jpe-ansible/homelab-contracts/commit/d122c75e29426b02352750c15937a39835117805))

## [5.115.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.114.0...v5.115.0) (2026-12-26)


### Features

* **agent_callers:** list the coding work loop as a vikunja agent ([#597](https://github.com/jpe-ansible/homelab-contracts/issues/597)) ([963254c](https://github.com/jpe-ansible/homelab-contracts/commit/963254c2c6fecce033491f7a0dc223841075c384))
* **agent:** zcode run j-7e43ea67e31732a5 ([963254c](https://github.com/jpe-ansible/homelab-contracts/commit/963254c2c6fecce033491f7a0dc223841075c384))

## [5.114.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.113.2...v5.114.0) (2026-12-25)


### Features

* **schemas:** give every group a title and a sentence ([#595](https://github.com/jpe-ansible/homelab-contracts/issues/595)) ([e0db948](https://github.com/jpe-ansible/homelab-contracts/commit/e0db948fa8185e8b4e12e83c9fb4851f97bcd5de))

## [5.113.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.113.1...v5.113.2) (2026-12-25)


### Bug Fixes

* **openbao_secrets:** fail the play on undeclared named paths under ansible-core 2.22 ([#593](https://github.com/jpe-ansible/homelab-contracts/issues/593)) ([260ae15](https://github.com/jpe-ansible/homelab-contracts/commit/260ae15b55c2753c32829a4b977bf8e5c89e3d0a))

## [5.113.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.113.0...v5.113.1) (2026-12-25)


### Bug Fixes

* **ci:** leave coding loop branches to the loop ([#591](https://github.com/jpe-ansible/homelab-contracts/issues/591)) ([6332c04](https://github.com/jpe-ansible/homelab-contracts/commit/6332c04fb3496599978f1ea91d39b4290efd2910))

## [5.113.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.112.5...v5.113.0) (2026-12-25)


### Features

* **llm_roles:** share on-demand models across host classes ([#588](https://github.com/jpe-ansible/homelab-contracts/issues/588)) ([454c201](https://github.com/jpe-ansible/homelab-contracts/commit/454c201f50c4395cdc5a62c94560220dcbb4d7a5))

## [5.112.5](https://github.com/jpe-ansible/homelab-contracts/compare/v5.112.4...v5.112.5) (2026-12-24)


### Bug Fixes

* **openbao_secrets:** read in one step only on a Linux controller ([#584](https://github.com/jpe-ansible/homelab-contracts/issues/584)) ([9e07df5](https://github.com/jpe-ansible/homelab-contracts/commit/9e07df5a86413b5b8dbb8113855c0ee34a514990))

## [5.112.4](https://github.com/jpe-ansible/homelab-contracts/compare/v5.112.3...v5.112.4) (2026-12-24)


### Bug Fixes

* **run-ansible:** move a clean checkout that is only behind forward ([#582](https://github.com/jpe-ansible/homelab-contracts/issues/582)) ([b0f9106](https://github.com/jpe-ansible/homelab-contracts/commit/b0f91069f274c43e4fafca369bbade3f0af2e8cc))

## [5.112.3](https://github.com/jpe-ansible/homelab-contracts/compare/v5.112.2...v5.112.3) (2026-12-24)


### Performance Improvements

* **openbao_secrets:** read all paths of a domain in one step ([#580](https://github.com/jpe-ansible/homelab-contracts/issues/580)) ([b602128](https://github.com/jpe-ansible/homelab-contracts/commit/b602128e69d888eb4475b75297745a1a02be3762))

## [5.112.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.112.1...v5.112.2) (2026-12-24)


### Bug Fixes

* **ci:** let the repair jobs write as the OpenHands App ([#578](https://github.com/jpe-ansible/homelab-contracts/issues/578)) ([49acb43](https://github.com/jpe-ansible/homelab-contracts/commit/49acb43d39b4d70c6036ce3a89287e5c2b6d0706))

## [5.112.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.112.0...v5.112.1) (2026-12-24)


### Bug Fixes

* **bao_approle_cli:** keep the login that owns a minted GitHub token ([#576](https://github.com/jpe-ansible/homelab-contracts/issues/576)) ([4e8b393](https://github.com/jpe-ansible/homelab-contracts/commit/4e8b39326a1e41152b6fff6eec5a6a0a131d35e7))

## [5.112.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.111.1...v5.112.0) (2026-12-24)


### Features

* **inventory_resolve:** add virtual machines as inventory hosts ([#573](https://github.com/jpe-ansible/homelab-contracts/issues/573)) ([3b34144](https://github.com/jpe-ansible/homelab-contracts/commit/3b34144d6aaa64c4d7e29f3289f7c80edfee96c1))

## [5.111.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.111.0...v5.111.1) (2026-12-23)


### Bug Fixes

* **apt_cache_client:** never fetch packages around the cache ([#569](https://github.com/jpe-ansible/homelab-contracts/issues/569)) ([5055aff](https://github.com/jpe-ansible/homelab-contracts/commit/5055aff012e1eddfc509ea4c9d5aa8fe27b29920))

## [5.111.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.110.0...v5.111.0) (2026-12-23)


### Features

* **inventory_resolve:** add containers as inventory hosts ([#568](https://github.com/jpe-ansible/homelab-contracts/issues/568)) ([33a03d4](https://github.com/jpe-ansible/homelab-contracts/commit/33a03d4ad1a8d680f1394f0cbecead704504edc1))

## [5.110.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.109.0...v5.110.0) (2026-12-23)


### Features

* **inventory_resolve:** find the containers that are ready for ssh in one scan ([#564](https://github.com/jpe-ansible/homelab-contracts/issues/564)) ([b9c08f1](https://github.com/jpe-ansible/homelab-contracts/commit/b9c08f13c2d712306344743912e20da3e5ea73a9))

## [5.109.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.108.0...v5.109.0) (2026-12-23)


### Features

* **groups:** add the one list of group names and its check ([#563](https://github.com/jpe-ansible/homelab-contracts/issues/563)) ([4911643](https://github.com/jpe-ansible/homelab-contracts/commit/49116430443273ca648262bea48a13b238dde109))

## [5.108.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.107.0...v5.108.0) (2026-12-23)


### Features

* **schemas:** add the LIST_CHANNELS setting word ([#561](https://github.com/jpe-ansible/homelab-contracts/issues/561)) ([c33e44d](https://github.com/jpe-ansible/homelab-contracts/commit/c33e44d99ce7b60b60aa9abc8569ab17355ca3e6))

## [5.107.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.106.0...v5.107.0) (2026-12-23)


### Features

* **ansible:** let a router leave out the caller's labels ([#559](https://github.com/jpe-ansible/homelab-contracts/issues/559)) ([d7a7239](https://github.com/jpe-ansible/homelab-contracts/commit/d7a7239e0a52328c58285564ab95f3cfde2a8b14))

## [5.106.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.105.6...v5.106.0) (2026-12-23)


### Features

* **ansible:** define the telemetry labels of AI tools once ([#557](https://github.com/jpe-ansible/homelab-contracts/issues/557)) ([e3826e5](https://github.com/jpe-ansible/homelab-contracts/commit/e3826e59cb6436c83c1b0bb9527fbc3b0f2574f2))

## [5.105.6](https://github.com/jpe-ansible/homelab-contracts/compare/v5.105.5...v5.105.6) (2026-12-23)


### Bug Fixes

* **inventory_resolve:** retry the KV inventory read on HTTP 5xx ([#555](https://github.com/jpe-ansible/homelab-contracts/issues/555)) ([3c92ed7](https://github.com/jpe-ansible/homelab-contracts/commit/3c92ed708f2a6ab264e5e92b80e10d6ca9437a13))

## [5.105.5](https://github.com/jpe-ansible/homelab-contracts/compare/v5.105.4...v5.105.5) (2026-12-23)


### Bug Fixes

* **ci:** pass the OpenBao address to the manual repair job ([#552](https://github.com/jpe-ansible/homelab-contracts/issues/552)) ([fcd0295](https://github.com/jpe-ansible/homelab-contracts/commit/fcd029572a6d01e9dd3ed67e4cc2b900c0a64eec))

## [5.105.4](https://github.com/jpe-ansible/homelab-contracts/compare/v5.105.3...v5.105.4) (2026-12-23)


### Bug Fixes

* **ci:** pass the model key to the shared repair workflow ([#550](https://github.com/jpe-ansible/homelab-contracts/issues/550)) ([b7aa013](https://github.com/jpe-ansible/homelab-contracts/commit/b7aa013e47304b277607a08095fa32b17587b15b))

## [5.105.3](https://github.com/jpe-ansible/homelab-contracts/compare/v5.105.2...v5.105.3) (2026-12-22)


### Bug Fixes

* **llm_model_catalog:** remove GLM-4.7-REAP-50 from the model policy ([#545](https://github.com/jpe-ansible/homelab-contracts/issues/545)) ([708ad35](https://github.com/jpe-ansible/homelab-contracts/commit/708ad3554264cef13efc6e1570555948f84cdda1))

## [5.105.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.105.1...v5.105.2) (2026-12-22)


### Bug Fixes

* **llm_model_catalog:** size the small coder's context to its card ([#542](https://github.com/jpe-ansible/homelab-contracts/issues/542)) ([8836889](https://github.com/jpe-ansible/homelab-contracts/commit/88368899fc50d467b95b7b0a21e7de5fa13c9da1))

## [5.105.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.105.0...v5.105.1) (2026-12-22)


### Bug Fixes

* **agent_callers:** drop the unused Semaphore read login ([#540](https://github.com/jpe-ansible/homelab-contracts/issues/540)) ([7d19404](https://github.com/jpe-ansible/homelab-contracts/commit/7d194044bac19edb4b2a679d6e1afb69c5a31461))

## [5.105.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.104.2...v5.105.0) (2026-12-22)


### Features

* **ci:** run the router's push check on changed contracts ([#538](https://github.com/jpe-ansible/homelab-contracts/issues/538)) ([35ff9dc](https://github.com/jpe-ansible/homelab-contracts/commit/35ff9dc60d863258c71403f608a8b7a11ed1ebd4))

## [5.104.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.104.1...v5.104.2) (2026-12-22)


### Bug Fixes

* **llm_model_catalog:** send one request at a time to the workstation model ([#536](https://github.com/jpe-ansible/homelab-contracts/issues/536)) ([cf758a1](https://github.com/jpe-ansible/homelab-contracts/commit/cf758a1b416f727045ffb0cbb03eee330a2cfcd5))

## [5.104.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.104.0...v5.104.1) (2026-12-22)


### Bug Fixes

* **llm_model_catalog:** send two requests at once to the workstation model ([#534](https://github.com/jpe-ansible/homelab-contracts/issues/534)) ([9dbc611](https://github.com/jpe-ansible/homelab-contracts/commit/9dbc61106cd8a40091018a296b69bb014acda52d))

## [5.104.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.103.0...v5.104.0) (2026-12-22)


### Features

* **llm_model_catalog:** add a decision model and a small coder ([#532](https://github.com/jpe-ansible/homelab-contracts/issues/532)) ([59afb5e](https://github.com/jpe-ansible/homelab-contracts/commit/59afb5ed304079768c50c2e12f019ecb6488d033))

## [5.103.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.102.1...v5.103.0) (2026-12-22)


### Features

* **agent_callers:** add a read-only Semaphore login row ([#530](https://github.com/jpe-ansible/homelab-contracts/issues/530)) ([09cfd66](https://github.com/jpe-ansible/homelab-contracts/commit/09cfd669a0b43baa32c71fd3879be6ea3ff059bf))

## [5.102.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.102.0...v5.102.1) (2026-12-22)


### Bug Fixes

* **inventory_resolve:** read the store credentials when KV supplies the inventory ([#527](https://github.com/jpe-ansible/homelab-contracts/issues/527)) ([55320d8](https://github.com/jpe-ansible/homelab-contracts/commit/55320d86df7c47154029a40bad779dd12054d9ea))

## [5.102.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.101.1...v5.102.0) (2026-12-20)


### Features

* **catalog:** add Qwen Cloud subscription models ([#525](https://github.com/jpe-ansible/homelab-contracts/issues/525)) ([60229e3](https://github.com/jpe-ansible/homelab-contracts/commit/60229e33c10fef2e5ca60a61734e18d68a249451))

## [5.101.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.101.0...v5.101.1) (2026-12-20)


### Bug Fixes

* **inventory_resolve:** guard the KV-resolved mark when the KV read is skipped or missing ([#523](https://github.com/jpe-ansible/homelab-contracts/issues/523)) ([3163639](https://github.com/jpe-ansible/homelab-contracts/commit/3163639bc86e02972c05adb3f690c457c627c1be))

## [5.101.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.100.0...v5.101.0) (2026-12-20)


### Features

* **inventory_resolve:** read the base inventory from OpenBao KV ([#519](https://github.com/jpe-ansible/homelab-contracts/issues/519)) ([7f5d83e](https://github.com/jpe-ansible/homelab-contracts/commit/7f5d83e29e9b9c164e86b0f8636c8dc8d12ef2da))

## [5.100.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.99.0...v5.100.0) (2026-12-20)


### Features

* **agent_callers:** register agent-evals as a trusted batch caller ([#520](https://github.com/jpe-ansible/homelab-contracts/issues/520)) ([1b107d5](https://github.com/jpe-ansible/homelab-contracts/commit/1b107d55eb65178bd5cd0935c22a71e9a78d3c2a))
* **catalog_scope:** add the shared catalog scope selector role ([#515](https://github.com/jpe-ansible/homelab-contracts/issues/515)) ([e7cde1d](https://github.com/jpe-ansible/homelab-contracts/commit/e7cde1d4a6ee9d4b3097b36a1c5740a0e69052d3))
* **semaphore-run:** add status and name missing store credentials ([#517](https://github.com/jpe-ansible/homelab-contracts/issues/517)) ([79ff7a0](https://github.com/jpe-ansible/homelab-contracts/commit/79ff7a013bf57513e48271e6da674408d2358b1c))

## [5.99.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.98.2...v5.99.0) (2026-12-19)


### Features

* **secret-path:** add the mirrored config form and the SERIAL_NUMBER setting ([#513](https://github.com/jpe-ansible/homelab-contracts/issues/513)) ([41aa40b](https://github.com/jpe-ansible/homelab-contracts/commit/41aa40b3a894ceb5569fc001b3b23252fe07ca89))

## [5.98.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.98.1...v5.98.2) (2026-12-19)


### Bug Fixes

* **inventory_resolve:** keep the object-storage credentials an earlier inclusion read ([#511](https://github.com/jpe-ansible/homelab-contracts/issues/511)) ([8a8d4d8](https://github.com/jpe-ansible/homelab-contracts/commit/8a8d4d84cf94a8516083fa25a9313ba41c21ca19))

## [5.98.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.98.0...v5.98.1) (2026-12-19)


### Bug Fixes

* **deployment-json:** default to the S3 backend until consumers read KV ([#509](https://github.com/jpe-ansible/homelab-contracts/issues/509)) ([63641f7](https://github.com/jpe-ansible/homelab-contracts/commit/63641f708bd2a66b3dde66c1a41ea80d30d4a2f9))

## [5.98.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.97.0...v5.98.0) (2026-12-19)


### Features

* **catalog:** add qwen3.8-flash, qwen3.8-max and qwen4-max ([#504](https://github.com/jpe-ansible/homelab-contracts/issues/504)) ([8b40f78](https://github.com/jpe-ansible/homelab-contracts/commit/8b40f7857f963efe99d53732f3987619030b96ff))
* **deployment-json:** store the document in OpenBao KV ([#496](https://github.com/jpe-ansible/homelab-contracts/issues/496)) ([7ed1660](https://github.com/jpe-ansible/homelab-contracts/commit/7ed1660a80f4e601f5c21d3e2d195edb05acf277))
* **inventory_resolve:** check an artifact against the document version in OpenBao KV ([#508](https://github.com/jpe-ansible/homelab-contracts/issues/508)) ([fd4b21c](https://github.com/jpe-ansible/homelab-contracts/commit/fd4b21c7c596de545a5be87f3cf08641d9fc8c34))
* **secret-path:** add shell and OpenTofu resolvers over the shared grammar ([#501](https://github.com/jpe-ansible/homelab-contracts/issues/501)) ([db6665e](https://github.com/jpe-ansible/homelab-contracts/commit/db6665e8a92331cfb29c14707e02c2c28b8bdd7d))


### Bug Fixes

* **ci:** drop the label trigger the event policy blocks ([#503](https://github.com/jpe-ansible/homelab-contracts/issues/503)) ([1a4f5ef](https://github.com/jpe-ansible/homelab-contracts/commit/1a4f5ef5dd99a95ddf213362dc9e3e76ed193446))

## [5.97.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.96.0...v5.97.0) (2026-12-19)


### Features

* **apps-catalog:** add area and database consumer contracts ([#502](https://github.com/jpe-ansible/homelab-contracts/issues/502)) ([b680dd4](https://github.com/jpe-ansible/homelab-contracts/commit/b680dd4a6cdf204d4d4d5293cc0139dde3819513))
* **inventory:** compose private routes from optional inventory sources ([#498](https://github.com/jpe-ansible/homelab-contracts/issues/498)) ([214c8b1](https://github.com/jpe-ansible/homelab-contracts/commit/214c8b1f1b44f07969b5772d3bb09dce215add0e))

## [5.96.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.95.0...v5.96.0) (2026-12-16)


### Features

* **contracts:** define the versioned application deployment catalog ([#497](https://github.com/jpe-ansible/homelab-contracts/issues/497)) ([dd18179](https://github.com/jpe-ansible/homelab-contracts/commit/dd181795354ad2d53580febfa19efc70d5c1211c))

## [5.95.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.94.0...v5.95.0) (2026-12-12)


### Features

* **inventory_resolve:** merge per-tier inventory objects ([#491](https://github.com/jpe-ansible/homelab-contracts/issues/491)) ([951386f](https://github.com/jpe-ansible/homelab-contracts/commit/951386f56d019226e7317b79e56c494af6360dc8))


### Bug Fixes

* **openbao_secrets:** retry the seed read while a new writer token propagates ([#490](https://github.com/jpe-ansible/homelab-contracts/issues/490)) ([e58df08](https://github.com/jpe-ansible/homelab-contracts/commit/e58df08c8ca3bd703169137658e6fd8f6d885ca2))

## [5.94.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.93.0...v5.94.0) (2026-12-09)


### Features

* **cribl_edge:** summarise successful traefik access lines per window ([#487](https://github.com/jpe-ansible/homelab-contracts/issues/487)) ([2ccd7f4](https://github.com/jpe-ansible/homelab-contracts/commit/2ccd7f4363f524078c536eacdc15f86d876851ea))


### Bug Fixes

* **ci:** pass Run workflow numbers to the fixer as numbers ([#486](https://github.com/jpe-ansible/homelab-contracts/issues/486)) ([66b98ba](https://github.com/jpe-ansible/homelab-contracts/commit/66b98ba06bc025f9d9123a24bb54d8736700161b))
* **llm_model_catalog:** describe qwen4-35b-a3b as FP8 vLLM serving ([#482](https://github.com/jpe-ansible/homelab-contracts/issues/482)) ([1e9c727](https://github.com/jpe-ansible/homelab-contracts/commit/1e9c727955928fec9166389c0b474987f9daaf97))
* **llm_model_catalog:** restore the qwen4-35b-a3b entry that consumers read ([#489](https://github.com/jpe-ansible/homelab-contracts/issues/489)) ([502f029](https://github.com/jpe-ansible/homelab-contracts/commit/502f029a3b6b17109a8ef8423249f628e294b2ce))

## [5.93.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.92.0...v5.93.0) (2026-12-09)


### Features

* **llm_model_catalog:** catalog the freellmapi gateway model ([#484](https://github.com/jpe-ansible/homelab-contracts/issues/484)) ([fcc5538](https://github.com/jpe-ansible/homelab-contracts/commit/fcc553813e04ac4dc86e4fac6a1378c41f4689d6))
* **schemas:** accept arrangement grants named by path sections ([#483](https://github.com/jpe-ansible/homelab-contracts/issues/483)) ([f31c888](https://github.com/jpe-ansible/homelab-contracts/commit/f31c8884fceb3e1284f367edbb95add514c8db3f))

## [5.92.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.91.0...v5.92.0) (2026-12-07)


### Features

* **cribl_edge:** archive syslog inputs to an S3-compatible bucket ([#477](https://github.com/jpe-ansible/homelab-contracts/issues/477)) ([a9212d5](https://github.com/jpe-ansible/homelab-contracts/commit/a9212d5356361341c5ea1330f95628429f401fb9))
* **schemas:** add the FREE_RESPONSE_CHANNELS setting word ([#481](https://github.com/jpe-ansible/homelab-contracts/issues/481)) ([d93b94c](https://github.com/jpe-ansible/homelab-contracts/commit/d93b94c1e48564bbe755192d0ef15ea14cf6e71b))
* **schemas:** allow arrangement grants that name a service instance ([#479](https://github.com/jpe-ansible/homelab-contracts/issues/479)) ([75960c2](https://github.com/jpe-ansible/homelab-contracts/commit/75960c2f80aa5d46846f020586bf858e94a373f5))

## [5.91.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.90.0...v5.91.0) (2026-12-07)


### Features

* **cribl_edge:** sample Traefik 2xx/3xx lines and collapse repeated firewall flows in the syslog pipeline ([#475](https://github.com/jpe-ansible/homelab-contracts/issues/475)) ([3a4cb00](https://github.com/jpe-ansible/homelab-contracts/commit/3a4cb0013834dc0d69bf76f610cefee564a001d1))

## [5.90.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.89.1...v5.90.0) (2026-12-07)


### Features

* **openbao_secrets:** fail a domain when two paths set one field to different values ([#431](https://github.com/jpe-ansible/homelab-contracts/issues/431)) ([ae9f713](https://github.com/jpe-ansible/homelab-contracts/commit/ae9f71339dbe64743bc94ea82190c4f4a015a2d8))

## [5.89.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.89.0...v5.89.1) (2026-12-07)


### Bug Fixes

* **agent_callers:** skip callers without app_logins before the sameas test ([#472](https://github.com/jpe-ansible/homelab-contracts/issues/472)) ([7ecafac](https://github.com/jpe-ansible/homelab-contracts/commit/7ecafacb4a8ec0907dca77ec06bcdf52764d95e5))

## [5.89.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.88.0...v5.89.0) (2026-12-07)


### Features

* **agent_callers:** give app_logins callers a login in every agent-login app ([#467](https://github.com/jpe-ansible/homelab-contracts/issues/467)) ([7a52861](https://github.com/jpe-ansible/homelab-contracts/commit/7a52861db43fbdd3bdeb19344c0ad11b1ef23d1c))

## [5.88.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.87.0...v5.88.0) (2026-12-06)


### Features

* **ci:** start the pull request fixer by label or Run workflow ([#468](https://github.com/jpe-ansible/homelab-contracts/issues/468)) ([54c977d](https://github.com/jpe-ansible/homelab-contracts/commit/54c977d8d7067b7aba07a8c7041626f5083ca1ac))

## [5.87.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.86.0...v5.87.0) (2026-12-05)


### Features

* **llm-model-catalog:** add the stream-1-mini cleanup model ([#462](https://github.com/jpe-ansible/homelab-contracts/issues/462)) ([69c8f6a](https://github.com/jpe-ansible/homelab-contracts/commit/69c8f6a0cf4ee5562ce287d6d43da1a964bac589))

## [5.86.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.85.3...v5.86.0) (2026-12-05)


### Features

* **llm-model-catalog:** register the fusion complexity router ([#460](https://github.com/jpe-ansible/homelab-contracts/issues/460)) ([92179c4](https://github.com/jpe-ansible/homelab-contracts/commit/92179c435f831d836ddeaefb1f7f07819ff6d7e2))

## [5.85.3](https://github.com/jpe-ansible/homelab-contracts/compare/v5.85.2...v5.85.3) (2026-12-04)


### Bug Fixes

* **openbao_secrets:** report the writer token's observed identity on mismatch ([#455](https://github.com/jpe-ansible/homelab-contracts/issues/455)) ([0a825f4](https://github.com/jpe-ansible/homelab-contracts/commit/0a825f448d18a5b9526d7c5be3e8545fcb46c263))

## [5.85.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.85.1...v5.85.2) (2026-12-04)


### Bug Fixes

* **llm-model-catalog:** move the model policy as_of date to 2026-12-04 ([#453](https://github.com/jpe-ansible/homelab-contracts/issues/453)) ([cd11fb1](https://github.com/jpe-ansible/homelab-contracts/commit/cd11fb1d5208dfa2d272fbc0a821d9d4f787f5d2))

## [5.85.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.85.0...v5.85.1) (2026-12-04)


### Bug Fixes

* **llm-roles:** route the workstation host and the GPU catalog entry to Qwen4-35B-A3B ([#451](https://github.com/jpe-ansible/homelab-contracts/issues/451)) ([f38c6f8](https://github.com/jpe-ansible/homelab-contracts/commit/f38c6f8cab2a905d9025d61d3a2e14155cc10f32))

## [5.85.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.84.0...v5.85.0) (2026-12-04)


### Features

* **llm-model-catalog:** make Qwen4-35B-A3B the default model and drop Qwen3.8 entries ([c5fa31b](https://github.com/jpe-ansible/homelab-contracts/commit/c5fa31b53ada63e5d25ed779d48e4bdcc0984656))
* **llm-model-catalog:** make Qwen4-35B-A3B the default model and drop Qwen3.8 entries ([#449](https://github.com/jpe-ansible/homelab-contracts/issues/449)) ([c3e0324](https://github.com/jpe-ansible/homelab-contracts/commit/c3e03246a999e6abee7fca236d1a0aac8937b130))

## [5.84.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.83.0...v5.84.0) (2026-12-04)


### Features

* **agent:** zcode run j-9bcdb9ab067d05a2 ([537ff16](https://github.com/jpe-ansible/homelab-contracts/commit/537ff166dec724c8302f33b4eca5d5c35667fdee))
* **ci:** add a shared model-id retype scanner ([#442](https://github.com/jpe-ansible/homelab-contracts/issues/442)) ([537ff16](https://github.com/jpe-ansible/homelab-contracts/commit/537ff166dec724c8302f33b4eca5d5c35667fdee))

## [5.83.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.82.0...v5.83.0) (2026-12-04)


### Features

* **model-policy:** record retired Qwen3.8 and Inkling builds ([#441](https://github.com/jpe-ansible/homelab-contracts/issues/441)) ([6c8c1c3](https://github.com/jpe-ansible/homelab-contracts/commit/6c8c1c33e01844afc315321275f06677500b67b8))

## [5.82.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.81.2...v5.82.0) (2026-12-04)


### Features

* **ci:** reusable model-literal scan workflow ([#444](https://github.com/jpe-ansible/homelab-contracts/issues/444)) ([63699d3](https://github.com/jpe-ansible/homelab-contracts/commit/63699d3801cdfde4e3f9a4de6c8375f0f0cd7222))


### Bug Fixes

* **ci:** never flag lane names in the model-literal scan ([#446](https://github.com/jpe-ansible/homelab-contracts/issues/446)) ([1697ae7](https://github.com/jpe-ansible/homelab-contracts/commit/1697ae747b9c3ba31393baaee23a1160e10e5be3))

## [5.81.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.81.1...v5.81.2) (2026-11-30)


### Performance Improvements

* **openbao_secrets:** replace per-path bookkeeping loops with filters ([#439](https://github.com/jpe-ansible/homelab-contracts/issues/439)) ([69f281e](https://github.com/jpe-ansible/homelab-contracts/commit/69f281e69540adce41fd2eead1beeb6bcee78a56))

## [5.81.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.81.0...v5.81.1) (2026-11-30)


### Bug Fixes

* **openbao_secrets:** read the arrangement with the runner's AppRole ([#437](https://github.com/jpe-ansible/homelab-contracts/issues/437)) ([b1cf3a6](https://github.com/jpe-ansible/homelab-contracts/commit/b1cf3a600f20f93603070a1ac3e1e6bfb9ad083d))

## [5.81.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.80.0...v5.81.0) (2026-11-30)


### Features

* **openbao_secrets:** resolve domain paths named by service through the arrangement ([#434](https://github.com/jpe-ansible/homelab-contracts/issues/434)) ([0f23ae2](https://github.com/jpe-ansible/homelab-contracts/commit/0f23ae2ef3619a2e27b3b03f8cb79454c072140c))
* **secret_path:** derive field names and find the zone from the arrangement ([#432](https://github.com/jpe-ansible/homelab-contracts/issues/432)) ([01c43ca](https://github.com/jpe-ansible/homelab-contracts/commit/01c43cacbc8e5a10026ab039b6918eb0b208bfc1))


### Bug Fixes

* **ci:** link the checkout as dryvist.homelab for the read-path contract ([#436](https://github.com/jpe-ansible/homelab-contracts/issues/436)) ([20425b3](https://github.com/jpe-ansible/homelab-contracts/commit/20425b34c0b8e60b8ec91d671f77c0f8acb7ada9))
* **secret_path:** derive a field name without a zone ([#435](https://github.com/jpe-ansible/homelab-contracts/issues/435)) ([5479926](https://github.com/jpe-ansible/homelab-contracts/commit/54799265396cb61cf67952d06b41fa48764e48ad))

## [5.80.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.79.3...v5.80.0) (2026-11-28)


### Features

* **agent_callers:** register pepper as a trusted caller ([#429](https://github.com/jpe-ansible/homelab-contracts/issues/429)) ([0bbec42](https://github.com/jpe-ansible/homelab-contracts/commit/0bbec4295e87669fa13e89a5e9f654f1e7f7519c))

## [5.79.3](https://github.com/jpe-ansible/homelab-contracts/compare/v5.79.2...v5.79.3) (2026-11-27)


### Bug Fixes

* **docker_engine:** keep the Docker apt repository entry on one line ([#427](https://github.com/jpe-ansible/homelab-contracts/issues/427)) ([0eecaed](https://github.com/jpe-ansible/homelab-contracts/commit/0eecaed0779f062f8654b77777ce9d2ba6d3beb7))

## [5.79.2](https://github.com/jpe-ansible/homelab-contracts/compare/v5.79.1...v5.79.2) (2026-11-26)


### Bug Fixes

* **inventory_resolve:** write the runner cache under --check ([#425](https://github.com/jpe-ansible/homelab-contracts/issues/425)) ([dd69ac3](https://github.com/jpe-ansible/homelab-contracts/commit/dd69ac376cbfd8aaf54d1372944d5df7c068bb69))

## [5.79.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.79.0...v5.79.1) (2026-11-26)


### Bug Fixes

* **inventory_resolve:** keep the store download's failure reason and bound it with botocore timeouts ([#423](https://github.com/jpe-ansible/homelab-contracts/issues/423)) ([eeeb91a](https://github.com/jpe-ansible/homelab-contracts/commit/eeeb91ac24b59a509b371e6899bc228e57364af3))

## [5.79.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.78.1...v5.79.0) (2026-11-26)


### Features

* **inventory_resolve:** fall back to the last good inventory when the object store is down ([#420](https://github.com/jpe-ansible/homelab-contracts/issues/420)) ([99376fe](https://github.com/jpe-ansible/homelab-contracts/commit/99376fe4a727e58964b2539ac71a79ae191e94c0))

## [5.78.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.78.0...v5.78.1) (2026-11-26)


### Bug Fixes

* **inventory_resolve:** bound the object-store inventory download ([#417](https://github.com/jpe-ansible/homelab-contracts/issues/417)) ([1d4b05e](https://github.com/jpe-ansible/homelab-contracts/commit/1d4b05ec7f03ebad7d0e4cb3de62d1c2ea421c89))

## [5.78.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.77.0...v5.78.0) (2026-11-26)


### Features

* **agent:** zcode run j-ab7c9516bfec8691 ([6694dca](https://github.com/jpe-ansible/homelab-contracts/commit/6694dca43968bbd063b78f03f4fa69e6c453a63c))


### Bug Fixes

* **inventory_resolve:** bound the object-store inventory download ([#418](https://github.com/jpe-ansible/homelab-contracts/issues/418)) ([6694dca](https://github.com/jpe-ansible/homelab-contracts/commit/6694dca43968bbd063b78f03f4fa69e6c453a63c))

## [5.77.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.76.0...v5.77.0) (2026-11-23)


### Features

* **agent_callers:** add the litellm-local-workstation caller to the public tier ([#413](https://github.com/jpe-ansible/homelab-contracts/issues/413)) ([702fd09](https://github.com/jpe-ansible/homelab-contracts/commit/702fd09659f78ed11f78044ce4c35e6d5ac56533))

## [5.76.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.75.0...v5.76.0) (2026-11-23)


### Features

* **llm-model-catalog:** add GPU speech and MiMo GGUF records ([#411](https://github.com/jpe-ansible/homelab-contracts/issues/411)) ([49e82d4](https://github.com/jpe-ansible/homelab-contracts/commit/49e82d4da15adafeb7744dad05d9d41c85abbaa5))

## [5.75.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.74.0...v5.75.0) (2026-11-23)


### Features

* **llm-roles:** keep the shared MLX residents on workstations ([#409](https://github.com/jpe-ansible/homelab-contracts/issues/409)) ([504edc2](https://github.com/jpe-ansible/homelab-contracts/commit/504edc2f286d23bdf0013f7c0cb8915b8c588a4a))

## [5.74.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.73.0...v5.74.0) (2026-11-23)


### Features

* **llm-catalog:** add four MLX artifact records ([#407](https://github.com/jpe-ansible/homelab-contracts/issues/407)) ([3776d4d](https://github.com/jpe-ansible/homelab-contracts/commit/3776d4d337fbf7638cfa4796f7420cf63ffec3d8))

## [5.73.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.72.0...v5.73.0) (2026-11-20)


### Features

* **schema:** allow optional A2A endpoint, callers and peers on roster agents ([#403](https://github.com/jpe-ansible/homelab-contracts/issues/403)) ([818f198](https://github.com/jpe-ansible/homelab-contracts/commit/818f198473f7bc8250f9387983d2818f0cc67492))

## [5.72.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.71.0...v5.72.0) (2026-11-16)


### Features

* **agent_callers:** add a public caller tier and the sandbox-agent caller ([#393](https://github.com/jpe-ansible/homelab-contracts/issues/393)) ([e1a1462](https://github.com/jpe-ansible/homelab-contracts/commit/e1a1462edc2c62e46213f571b2314d41b688e9a2))

## [5.71.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.70.0...v5.71.0) (2026-11-16)


### Features

* **schemas:** accept build, owned, user and version field types in the YouTrack schema ([#397](https://github.com/jpe-ansible/homelab-contracts/issues/397)) ([007d883](https://github.com/jpe-ansible/homelab-contracts/commit/007d8838d8f9609e6867e3de0d3dde48dab9a338))

## [5.70.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.69.0...v5.70.0) (2026-11-16)


### Features

* **schemas:** add the YouTrack declaration document schema ([#394](https://github.com/jpe-ansible/homelab-contracts/issues/394)) ([fedfbcd](https://github.com/jpe-ansible/homelab-contracts/commit/fedfbcd7dd1dbe16f1e2bca367c0eb1aaa7e268e))


### Bug Fixes

* **deployment-json:** guard a put to an object without a containers map ([#395](https://github.com/jpe-ansible/homelab-contracts/issues/395)) ([aff727a](https://github.com/jpe-ansible/homelab-contracts/commit/aff727a4d99932fb910faad0b4b84d00c14e7d6e))

## [5.69.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.68.0...v5.69.0) (2026-11-16)


### Features

* **secrets:** add a filter that builds a secret path from its parts ([#390](https://github.com/jpe-ansible/homelab-contracts/issues/390)) ([ec510eb](https://github.com/jpe-ansible/homelab-contracts/commit/ec510eb44aa2ea911978782cdae072f9601e0694))

## [5.68.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.67.0...v5.68.0) (2026-11-16)


### Features

* **agent_callers:** add the openhands gateway caller ([#387](https://github.com/jpe-ansible/homelab-contracts/issues/387)) ([de381c4](https://github.com/jpe-ansible/homelab-contracts/commit/de381c4c78f0417f239a40f380815513fe3584eb))

## [5.67.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.66.0...v5.67.0) (2026-11-15)


### Features

* **apt_cache_client:** shared apt cache client role ([#384](https://github.com/jpe-ansible/homelab-contracts/issues/384)) ([d364151](https://github.com/jpe-ansible/homelab-contracts/commit/d3641512e545f33573d862c480ee8e6d71e49469))
* **schemas:** optional llm_gpu_accelerator on containers ([#385](https://github.com/jpe-ansible/homelab-contracts/issues/385)) ([bd95487](https://github.com/jpe-ansible/homelab-contracts/commit/bd95487f4d0c3ec783012cdcb6a27d30620f24c8))

## [5.66.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.65.0...v5.66.0) (2026-11-14)


### Features

* **schemas:** mark restricted zones in the secrets arrangement ([#382](https://github.com/jpe-ansible/homelab-contracts/issues/382)) ([a449a2e](https://github.com/jpe-ansible/homelab-contracts/commit/a449a2e5f97cacfdd78f1f9a3ad497cf63369f83))

## [5.65.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.64.0...v5.65.0) (2026-11-14)


### Features

* **schemas:** add the secrets arrangement contract ([#380](https://github.com/jpe-ansible/homelab-contracts/issues/380)) ([fd150c5](https://github.com/jpe-ansible/homelab-contracts/commit/fd150c56afe4f539c7b1caa5f9f5e9bb96270a86))

## [5.64.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.63.0...v5.64.0) (2026-11-14)


### Features

* **catalog:** add download fields for the image-text model ([#378](https://github.com/jpe-ansible/homelab-contracts/issues/378)) ([71f4a3d](https://github.com/jpe-ansible/homelab-contracts/commit/71f4a3d129849ac860e19e30b3265a6e4907ed3b))

## [5.63.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.62.0...v5.63.0) (2026-11-14)


### Features

* **run-ansible:** add a fingerprint-checked host CA line to the per-run pin ([#375](https://github.com/jpe-ansible/homelab-contracts/issues/375)) ([e81a0ad](https://github.com/jpe-ansible/homelab-contracts/commit/e81a0ad487ded8d17edf0ef227a1924cf5b0416f))

## [5.62.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.61.1...v5.62.0) (2026-11-14)


### Features

* **models:** add Nemotron 3.5 Transcribe policy record ([#364](https://github.com/jpe-ansible/homelab-contracts/issues/364)) ([d76b040](https://github.com/jpe-ansible/homelab-contracts/commit/d76b04070d304a8d16f223440e06357165bce829))

## [5.61.1](https://github.com/jpe-ansible/homelab-contracts/compare/v5.61.0...v5.61.1) (2026-11-13)


### Bug Fixes

* keep the server host class on its own ocr model ([#372](https://github.com/jpe-ansible/homelab-contracts/issues/372)) ([0af3720](https://github.com/jpe-ansible/homelab-contracts/commit/0af3720f7878f3664e65a0c70a33c6ecbd011d22))

## [5.61.0](https://github.com/jpe-ansible/homelab-contracts/compare/v5.60.0...v5.61.0) (2026-11-13)


### Features

* map the ocr role to glm-ocr ([#368](https://github.com/jpe-ansible/homelab-contracts/issues/368)) ([0db86d9](https://github.com/jpe-ansible/homelab-contracts/commit/0db86d9b0aba34d91566473b0eeda3b8b6d13e2b))
* upgrade existing Cribl Edge installs ([#370](https://github.com/jpe-ansible/homelab-contracts/issues/370)) ([56f8547](https://github.com/jpe-ansible/homelab-contracts/commit/56f854755ef9cb426b115723b7247871a1d8bbc6))


### Bug Fixes

* **cribl:** update catalog to 4.20.4 ([#367](https://github.com/jpe-ansible/homelab-contracts/issues/367)) ([48e5b56](https://github.com/jpe-ansible/homelab-contracts/commit/48e5b56f7f465b44201c10ad5920aac049f42bd6))
* keep the YAML start marker in the collection manifest on release ([#371](https://github.com/jpe-ansible/homelab-contracts/issues/371)) ([45edab5](https://github.com/jpe-ansible/homelab-contracts/commit/45edab5f932685bb67c5c5f200d94d887a0e89e1))

## [5.60.0](https://github.com/dryvist/homelab-contracts/compare/v5.59.0...v5.60.0) (2026-11-12)


### Features

* **catalog:** add the qwen4-max-preview model ([#361](https://github.com/dryvist/homelab-contracts/issues/361)) ([5197061](https://github.com/dryvist/homelab-contracts/commit/51970616bc97dbf7fc0860f021792e49e4152033))

## [5.59.0](https://github.com/dryvist/homelab-contracts/compare/v5.58.1...v5.59.0) (2026-11-10)


### Features

* **agent:** zcode run j-d57b3cbdd66d8725 ([d27cb73](https://github.com/dryvist/homelab-contracts/commit/d27cb73fecb958c9555a48d4d30dac728e783cc0))


### Bug Fixes

* replace private names with role words ([#359](https://github.com/dryvist/homelab-contracts/issues/359)) ([d27cb73](https://github.com/dryvist/homelab-contracts/commit/d27cb73fecb958c9555a48d4d30dac728e783cc0))

## [5.58.1](https://github.com/dryvist/homelab-contracts/compare/v5.58.0...v5.58.1) (2026-11-09)


### Bug Fixes

* **llm_roles:** treat the OCR lane as pending until a router serves it ([#356](https://github.com/dryvist/homelab-contracts/issues/356)) ([96adf29](https://github.com/dryvist/homelab-contracts/commit/96adf29b713e09d49990b6738378b7f6db9defc4))

## [5.58.0](https://github.com/dryvist/homelab-contracts/compare/v5.57.2...v5.58.0) (2026-11-08)


### Features

* **cribl_edge:** publish UniFi firewall event counters ([#353](https://github.com/dryvist/homelab-contracts/issues/353)) ([d735cd3](https://github.com/dryvist/homelab-contracts/commit/d735cd39516accc025c1fb073de2af8c568ac719))

## [5.57.2](https://github.com/dryvist/homelab-contracts/compare/v5.57.1...v5.57.2) (2026-11-07)


### Bug Fixes

* **llm_model_catalog:** add a two-slot profile for the 4080 lane ([#351](https://github.com/dryvist/homelab-contracts/issues/351)) ([6822239](https://github.com/dryvist/homelab-contracts/commit/6822239f643e43e8172578e1e437e11d6a55215d))

## [5.57.1](https://github.com/dryvist/homelab-contracts/compare/v5.57.0...v5.57.1) (2026-11-07)


### Bug Fixes

* **llm_model_catalog:** declare the 4080 lane context window ([#349](https://github.com/dryvist/homelab-contracts/issues/349)) ([699a1c0](https://github.com/dryvist/homelab-contracts/commit/699a1c06ebffddd79dfbc9198d43eb841081189f))
* **llm_model_catalog:** declare the 4080 lane's context window ([699a1c0](https://github.com/dryvist/homelab-contracts/commit/699a1c06ebffddd79dfbc9198d43eb841081189f))

## [5.57.0](https://github.com/dryvist/homelab-contracts/compare/v5.56.0...v5.57.0) (2026-11-07)


### Features

* **llm_model_catalog:** add the 4080 small lane row ([#347](https://github.com/dryvist/homelab-contracts/issues/347)) ([26a333c](https://github.com/dryvist/homelab-contracts/commit/26a333c0c621ffbb1d928c21a0047af83c9078a3))

## [5.56.0](https://github.com/dryvist/homelab-contracts/compare/v5.55.1...v5.56.0) (2026-11-07)


### Features

* **model-policy:** add the RTX 6000 medium quant record ([#345](https://github.com/dryvist/homelab-contracts/issues/345)) ([977672c](https://github.com/dryvist/homelab-contracts/commit/977672ccc1db0e58bb884e57e97cef58e81c14d9))

## [5.55.1](https://github.com/dryvist/homelab-contracts/compare/v5.55.0...v5.55.1) (2026-11-07)


### Bug Fixes

* remove pin directory after optional checkout failure ([#343](https://github.com/dryvist/homelab-contracts/issues/343)) ([3f1d163](https://github.com/dryvist/homelab-contracts/commit/3f1d163e2168e2b35c44876d2accb185c7c4a4fd))

## [5.55.0](https://github.com/dryvist/homelab-contracts/compare/v5.54.2...v5.55.0) (2026-11-07)


### Features

* **model-policy:** admit the MLX cluster model until its age limit ([#336](https://github.com/dryvist/homelab-contracts/issues/336)) ([ba55482](https://github.com/dryvist/homelab-contracts/commit/ba55482fd76e2cfc70939ff045156addb65934c2))

## [5.54.2](https://github.com/dryvist/homelab-contracts/compare/v5.54.1...v5.54.2) (2026-11-07)


### Bug Fixes

* **model-policy:** require dated benchmark evidence for admission ([#334](https://github.com/dryvist/homelab-contracts/issues/334)) ([e1ff3c3](https://github.com/dryvist/homelab-contracts/commit/e1ff3c3fc6c58a34c6701c258e607bc4135962a2))

## [5.54.1](https://github.com/dryvist/homelab-contracts/compare/v5.54.0...v5.54.1) (2026-11-07)


### Bug Fixes

* **model-policy:** resolve role references before the revision gate ([#331](https://github.com/dryvist/homelab-contracts/issues/331)) ([8238e98](https://github.com/dryvist/homelab-contracts/commit/8238e98056704cc90bc4e4d441d73ca9297a6157))

## [5.54.0](https://github.com/dryvist/homelab-contracts/compare/v5.53.0...v5.54.0) (2026-11-07)


### Features

* **model-policy:** add shared model eligibility policy ([#326](https://github.com/dryvist/homelab-contracts/issues/326)) ([4fc4281](https://github.com/dryvist/homelab-contracts/commit/4fc42813b90144406c14e6684c3bda1d8aea7e11))

## [5.53.0](https://github.com/dryvist/homelab-contracts/compare/v5.52.0...v5.53.0) (2026-11-06)


### Features

* **ansible:** add lxc_mount_masks role for unusable container mounts ([#328](https://github.com/dryvist/homelab-contracts/issues/328)) ([fa49a19](https://github.com/dryvist/homelab-contracts/commit/fa49a19f36dc2225ef6047a6512fc7558f3b0a25))

## [5.52.0](https://github.com/dryvist/homelab-contracts/compare/v5.51.0...v5.52.0) (2026-11-05)


### Features

* **alias-parity:** accept a router names file in place of a release ref ([#323](https://github.com/dryvist/homelab-contracts/issues/323)) ([61a6fc1](https://github.com/dryvist/homelab-contracts/commit/61a6fc1004f174964db1a8dfbfba5f57e8d44bd5))

## [5.51.0](https://github.com/dryvist/homelab-contracts/compare/v5.50.0...v5.51.0) (2026-11-05)


### Features

* **lanes:** add recorder-medium to the lane vocabulary ([#320](https://github.com/dryvist/homelab-contracts/issues/320)) ([57ba9b8](https://github.com/dryvist/homelab-contracts/commit/57ba9b8d266097b1add5ea1f3b39b16612bd658c))

## [5.50.0](https://github.com/dryvist/homelab-contracts/compare/v5.49.0...v5.50.0) (2026-11-05)


### Features

* **contracts:** add the ingress route fields the proxmox-stack module emits ([#318](https://github.com/dryvist/homelab-contracts/issues/318)) ([3b7187f](https://github.com/dryvist/homelab-contracts/commit/3b7187fc881ac080e8562630216c5a997051c723))

## [5.49.0](https://github.com/dryvist/homelab-contracts/compare/v5.48.0...v5.49.0) (2026-11-03)


### Features

* **contracts:** publish the run-env document list ([#315](https://github.com/dryvist/homelab-contracts/issues/315)) ([9e480ac](https://github.com/dryvist/homelab-contracts/commit/9e480ac95ef432321aa14e28acbde1a28dec4a9e))

## [5.48.0](https://github.com/dryvist/homelab-contracts/compare/v5.47.0...v5.48.0) (2026-11-03)


### Features

* **llm_model_catalog:** add the Kimi K2.7 Code and Grok 4.7 OpenCode Go models ([#313](https://github.com/dryvist/homelab-contracts/issues/313)) ([77065f1](https://github.com/dryvist/homelab-contracts/commit/77065f13a8b72c2902aa171ce6de0e2d3e47fdf3))

## [5.47.0](https://github.com/dryvist/homelab-contracts/compare/v5.46.0...v5.47.0) (2026-11-03)


### Features

* **llm_model_catalog:** add 22 OpenCode Go model names ([#311](https://github.com/dryvist/homelab-contracts/issues/311)) ([100fcc4](https://github.com/dryvist/homelab-contracts/commit/100fcc46d37ec99a35dcd02bb03f40e29893e1bd))

## [5.46.0](https://github.com/dryvist/homelab-contracts/compare/v5.45.1...v5.46.0) (2026-11-03)


### Features

* **catalog:** add gpt-oss-120b MLX resident profile ([#309](https://github.com/dryvist/homelab-contracts/issues/309)) ([893df6c](https://github.com/dryvist/homelab-contracts/commit/893df6c4bb7dd4d678230fc6a35de5904d962b40))

## [5.45.1](https://github.com/dryvist/homelab-contracts/compare/v5.45.0...v5.45.1) (2026-11-02)


### Bug Fixes

* **cribl:** drop the retired Mac Edge pack from the edge_macos list ([#307](https://github.com/dryvist/homelab-contracts/issues/307)) ([821873e](https://github.com/dryvist/homelab-contracts/commit/821873e8cad0790876ae8102e9f7810481e6109a))

## [5.45.0](https://github.com/dryvist/homelab-contracts/compare/v5.44.1...v5.45.0) (2026-11-02)


### Features

* add the public router_key_class ([#305](https://github.com/dryvist/homelab-contracts/issues/305)) ([09749d9](https://github.com/dryvist/homelab-contracts/commit/09749d9ec067999d6b26c547a3af77ffed47beed))

## [5.44.1](https://github.com/dryvist/homelab-contracts/compare/v5.44.0...v5.44.1) (2026-11-02)


### Bug Fixes

* name the Doppler pair when approle-token refuses a stored role ([#303](https://github.com/dryvist/homelab-contracts/issues/303)) ([69d5c73](https://github.com/dryvist/homelab-contracts/commit/69d5c7390b5c7115c3bf3a419d5826619a506b6c))

## [5.44.0](https://github.com/dryvist/homelab-contracts/compare/v5.43.0...v5.44.0) (2026-11-01)


### Features

* **agents:** allow the local router key class ([#301](https://github.com/dryvist/homelab-contracts/issues/301)) ([a2c17a9](https://github.com/dryvist/homelab-contracts/commit/a2c17a9dd3acc6dfb63b6e2173e8497b6dae6cbd))

## [5.43.0](https://github.com/dryvist/homelab-contracts/compare/v5.42.0...v5.43.0) (2026-11-01)


### Features

* add logical agent ownership ([7b96abb](https://github.com/dryvist/homelab-contracts/commit/7b96abbbbfcaf8f39f65bc534774b20d01746ea9))
* add logical agent ownership to the inventory contract ([#299](https://github.com/dryvist/homelab-contracts/issues/299)) ([485c71b](https://github.com/dryvist/homelab-contracts/commit/485c71b4bed30978138cce1a6519e25367ee769d))


### Bug Fixes

* require logical owner specializations ([e0af0f2](https://github.com/dryvist/homelab-contracts/commit/e0af0f212b3c7d3ae262c12cfc806d828c58aa4a))
* wrap inventory fixture validation commands ([b46d597](https://github.com/dryvist/homelab-contracts/commit/b46d5970613706bc9ef50c03934e25bb469c1cc4))

## [5.42.0](https://github.com/dryvist/homelab-contracts/compare/v5.41.0...v5.42.0) (2026-10-31)


### Features

* **inventory:** add agent trust tier and specializations with one-owner validation ([#296](https://github.com/dryvist/homelab-contracts/issues/296)) ([cd29438](https://github.com/dryvist/homelab-contracts/commit/cd294381f9b57fb06e55dc058f07c001b09b1dfc))

## [5.41.0](https://github.com/dryvist/homelab-contracts/compare/v5.40.2...v5.41.0) (2026-10-31)


### Features

* **run-ansible:** export a short-lived seed writer token ([#294](https://github.com/dryvist/homelab-contracts/issues/294)) ([8e95e90](https://github.com/dryvist/homelab-contracts/commit/8e95e90666c7dc94cd3c3df086b6837d0e4dd4c7))

## [5.40.2](https://github.com/dryvist/homelab-contracts/compare/v5.40.1...v5.40.2) (2026-10-30)


### Bug Fixes

* **cribl_packs:** install Stream packs in Cribl's flat pack layout ([#292](https://github.com/dryvist/homelab-contracts/issues/292)) ([2f2f9fe](https://github.com/dryvist/homelab-contracts/commit/2f2f9fe3b4293450c1af6bb6486bf7282f98aa37))

## [5.40.1](https://github.com/dryvist/homelab-contracts/compare/v5.40.0...v5.40.1) (2026-10-30)


### Bug Fixes

* **cribl_packs:** give the Cribl user read access to installed packs ([#290](https://github.com/dryvist/homelab-contracts/issues/290)) ([84037b1](https://github.com/dryvist/homelab-contracts/commit/84037b1e7351116f907ded1e6c0935fd4e1c4df3))

## [5.40.0](https://github.com/dryvist/homelab-contracts/compare/v5.39.0...v5.40.0) (2026-10-30)


### Features

* **inventory:** define shared service desired state ([357e52f](https://github.com/dryvist/homelab-contracts/commit/357e52fe82d348a0bd68bf36b34af50a78a3f5d3))

## [5.39.0](https://github.com/dryvist/homelab-contracts/compare/v5.38.4...v5.39.0) (2026-10-30)


### Features

* **cribl_packs:** verify each installed pack has a manifest ([#286](https://github.com/dryvist/homelab-contracts/issues/286)) ([9275b61](https://github.com/dryvist/homelab-contracts/commit/9275b61ae2d1c2d780afcfef1e66236d99411fb2))

## [5.38.4](https://github.com/dryvist/homelab-contracts/compare/v5.38.3...v5.38.4) (2026-10-30)


### Bug Fixes

* **cribl_packs:** drop Stream package file whenever a catalog pack is unlisted ([#284](https://github.com/dryvist/homelab-contracts/issues/284)) ([21b3f73](https://github.com/dryvist/homelab-contracts/commit/21b3f7377948aad125af47e0292c35f0ebf8730a))

## [5.38.3](https://github.com/dryvist/homelab-contracts/compare/v5.38.2...v5.38.3) (2026-10-30)


### Bug Fixes

* **cribl_packs:** rebuild Stream package file after installing packs ([#282](https://github.com/dryvist/homelab-contracts/issues/282)) ([2c37f34](https://github.com/dryvist/homelab-contracts/commit/2c37f34b315a91e3088ebac6db8b0ded606796e7))

## [5.38.2](https://github.com/dryvist/homelab-contracts/compare/v5.38.1...v5.38.2) (2026-10-30)


### Bug Fixes

* **cribl_packs:** install Stream packs into the default pack tree ([#280](https://github.com/dryvist/homelab-contracts/issues/280)) ([a31251e](https://github.com/dryvist/homelab-contracts/commit/a31251e0fbdaf063d735b99d5a624380f6a9878c))

## [5.38.1](https://github.com/dryvist/homelab-contracts/compare/v5.38.0...v5.38.1) (2026-10-30)


### Bug Fixes

* **cribl_packs:** install Stream packs through the Cribl pack CLI ([#278](https://github.com/dryvist/homelab-contracts/issues/278)) ([ea34c28](https://github.com/dryvist/homelab-contracts/commit/ea34c28bf743d200240b555ccc12a6d5fee58964))

## [5.38.0](https://github.com/dryvist/homelab-contracts/compare/v5.37.3...v5.38.0) (2026-10-30)


### Features

* **openbao_secrets:** support required seed values ([#276](https://github.com/dryvist/homelab-contracts/issues/276)) ([cb91c8e](https://github.com/dryvist/homelab-contracts/commit/cb91c8e7295b19a88960918f4e065fc489499c06))

## [5.37.3](https://github.com/dryvist/homelab-contracts/compare/v5.37.2...v5.37.3) (2026-10-30)


### Bug Fixes

* **bao-approle:** require an https or loopback http address for login ([#274](https://github.com/dryvist/homelab-contracts/issues/274)) ([1c5b628](https://github.com/dryvist/homelab-contracts/commit/1c5b62874800be3c0f6df4dab9a380d51c50838b))

## [5.37.2](https://github.com/dryvist/homelab-contracts/compare/v5.37.1...v5.37.2) (2026-10-30)


### Bug Fixes

* **bao-approle:** accept a loopback http address for token calls ([#272](https://github.com/dryvist/homelab-contracts/issues/272)) ([8ca9bd8](https://github.com/dryvist/homelab-contracts/commit/8ca9bd80cc5229ab307c2cd91f56d90103ae8d7e))

## [5.37.1](https://github.com/dryvist/homelab-contracts/compare/v5.37.0...v5.37.1) (2026-10-29)


### Bug Fixes

* **langfuse_project_keys:** drop the expected writer policy assertion ([#270](https://github.com/dryvist/homelab-contracts/issues/270)) ([75ae22b](https://github.com/dryvist/homelab-contracts/commit/75ae22b0a185b2fb5c4d8fbfa411da76e0f9875c))
* **openbao_secrets:** send publish check-and-set version as an integer ([#269](https://github.com/dryvist/homelab-contracts/issues/269)) ([f5b6e23](https://github.com/dryvist/homelab-contracts/commit/f5b6e232d6b575c93b5c3a3d3c4ed6948be28ac7))

## [5.37.0](https://github.com/dryvist/homelab-contracts/compare/v5.36.0...v5.37.0) (2026-10-29)


### Features

* **bao_approle_cli:** install the shared AppRole CLI from the collection ([#267](https://github.com/dryvist/homelab-contracts/issues/267)) ([6b4772e](https://github.com/dryvist/homelab-contracts/commit/6b4772e0c20dc617807cc1d10812a14d555111f7))

## [5.36.0](https://github.com/dryvist/homelab-contracts/compare/v5.35.1...v5.36.0) (2026-10-29)


### Features

* add the macOS fan-out pack to the Stream pack list ([#239](https://github.com/dryvist/homelab-contracts/issues/239)) ([e66c4f5](https://github.com/dryvist/homelab-contracts/commit/e66c4f5c7c66f9918345163aa17eb046a64f0e0c))

## [5.35.1](https://github.com/dryvist/homelab-contracts/compare/v5.35.0...v5.35.1) (2026-10-29)


### Bug Fixes

* **langfuse_project_keys:** require the converge writer identity ([#264](https://github.com/dryvist/homelab-contracts/issues/264)) ([11edcfd](https://github.com/dryvist/homelab-contracts/commit/11edcfd39e03359f44380639f294eac27584e125))
* **langfuse_project_keys:** require the converge writer identity for both OpenBao calls ([11edcfd](https://github.com/dryvist/homelab-contracts/commit/11edcfd39e03359f44380639f294eac27584e125))

## [5.35.0](https://github.com/dryvist/homelab-contracts/compare/v5.34.0...v5.35.0) (2026-10-29)


### Features

* **bao-approle:** add shared OpenBao AppRole CLI ([#262](https://github.com/dryvist/homelab-contracts/issues/262)) ([6812ba3](https://github.com/dryvist/homelab-contracts/commit/6812ba33dda42f9dbdb23cce458d955b925beaf7))

## [5.34.0](https://github.com/dryvist/homelab-contracts/compare/v5.33.1...v5.34.0) (2026-10-29)


### Features

* **run-ansible:** allow localhost-only runs without SSH auth ([#260](https://github.com/dryvist/homelab-contracts/issues/260)) ([d28f2ba](https://github.com/dryvist/homelab-contracts/commit/d28f2ba5462fcb1d575926ae9980d362de77cbe3))

## [5.33.1](https://github.com/dryvist/homelab-contracts/compare/v5.33.0...v5.33.1) (2026-10-29)


### Bug Fixes

* **openbao_secrets:** fail publish on a refused read and write under check-and-set ([#258](https://github.com/dryvist/homelab-contracts/issues/258)) ([547adab](https://github.com/dryvist/homelab-contracts/commit/547adab58de54f0a8b60dbf3a070a0ded4497911))

## [5.33.0](https://github.com/dryvist/homelab-contracts/compare/v5.32.0...v5.33.0) (2026-10-29)


### Features

* **run-ansible:** allow a per-identity SSH CA sign role override ([#256](https://github.com/dryvist/homelab-contracts/issues/256)) ([13f8430](https://github.com/dryvist/homelab-contracts/commit/13f843069ede32884aefb556608f87d987df6c80))

## [5.32.0](https://github.com/dryvist/homelab-contracts/compare/v5.31.0...v5.32.0) (2026-10-29)


### Features

* close shared runner and openbao_secrets parity gaps ([#254](https://github.com/dryvist/homelab-contracts/issues/254)) ([d9d48c1](https://github.com/dryvist/homelab-contracts/commit/d9d48c150518d2aca672cddcc2e3207eea5c6977))

## [5.31.0](https://github.com/dryvist/homelab-contracts/compare/v5.30.0...v5.31.0) (2026-10-29)


### Features

* **run-ansible:** add opt-in parity switches for the remaining runner copies ([#252](https://github.com/dryvist/homelab-contracts/issues/252)) ([2036281](https://github.com/dryvist/homelab-contracts/commit/2036281750f52b208eeef53395442d961383ebb6))

## [5.30.0](https://github.com/dryvist/homelab-contracts/compare/v5.29.0...v5.30.0) (2026-10-29)


### Features

* **openbao_secrets:** add opt-in read-path switches ([#247](https://github.com/dryvist/homelab-contracts/issues/247)) ([553464e](https://github.com/dryvist/homelab-contracts/commit/553464e8700c9e874614345dee39702282f62097))


### Bug Fixes

* **run-ansible:** validate revoke attempts early, force host key checking, never trace ([#250](https://github.com/dryvist/homelab-contracts/issues/250)) ([23bd10d](https://github.com/dryvist/homelab-contracts/commit/23bd10d947df02bea6bbf34516cb3c29348936e5))

## [5.29.0](https://github.com/dryvist/homelab-contracts/compare/v5.28.0...v5.29.0) (2026-10-29)


### Features

* **run-ansible:** add the shared Ansible runner ([#248](https://github.com/dryvist/homelab-contracts/issues/248)) ([fe69377](https://github.com/dryvist/homelab-contracts/commit/fe69377e47c9993811d6611e0918efefe56aeaa0))

## [5.28.0](https://github.com/dryvist/homelab-contracts/compare/v5.27.1...v5.28.0) (2026-10-29)


### Features

* **langfuse_project_keys:** provision a Langfuse project key pair into OpenBao ([#245](https://github.com/dryvist/homelab-contracts/issues/245)) ([be7a4dc](https://github.com/dryvist/homelab-contracts/commit/be7a4dc8c6b78244860bae4c67dacadc4cf923c8))

## [5.27.1](https://github.com/dryvist/homelab-contracts/compare/v5.27.0...v5.27.1) (2026-10-29)


### Bug Fixes

* **openbao_secrets:** report a failed seed token revocation ([#243](https://github.com/dryvist/homelab-contracts/issues/243)) ([6947bcc](https://github.com/dryvist/homelab-contracts/commit/6947bcc553661c87f4b524c6dbc6f52519a300ff))

## [5.27.0](https://github.com/dryvist/homelab-contracts/compare/v5.26.0...v5.27.0) (2026-10-28)


### Features

* **cribl_edge:** list the eight released macOS Edge packs ([#238](https://github.com/dryvist/homelab-contracts/issues/238)) ([0555b2d](https://github.com/dryvist/homelab-contracts/commit/0555b2dc0b57a5a3725b01e8991f3cefbc6a097b))

## [5.26.0](https://github.com/dryvist/homelab-contracts/compare/v5.25.0...v5.26.0) (2026-10-28)


### Features

* **openbao_secrets:** return seed_generated values, check-mode placeholders, local fallback ([#236](https://github.com/dryvist/homelab-contracts/issues/236)) ([11e1055](https://github.com/dryvist/homelab-contracts/commit/11e10557ca8fe473ad60d4dee349877f318bb4ba))


### Bug Fixes

* **openbao_secrets:** send seed_generated CAS as an integer on every ansible-core ([#241](https://github.com/dryvist/homelab-contracts/issues/241)) ([159601b](https://github.com/dryvist/homelab-contracts/commit/159601bc7fcb870a9d65fd06e080bc07521ecdb3))

## [5.25.0](https://github.com/dryvist/homelab-contracts/compare/v5.24.0...v5.25.0) (2026-10-28)


### Features

* **openbao_secrets:** add seed_generated for generate-if-absent fields ([#231](https://github.com/dryvist/homelab-contracts/issues/231)) ([ef4145b](https://github.com/dryvist/homelab-contracts/commit/ef4145b2ce31d984bf119fefdc47b4004a57c8c7))

## [5.24.0](https://github.com/dryvist/homelab-contracts/compare/v5.23.0...v5.24.0) (2026-10-28)


### Features

* **semaphore-run:** add managed Semaphore dispatch CLI ([#229](https://github.com/dryvist/homelab-contracts/issues/229)) ([ae6d14a](https://github.com/dryvist/homelab-contracts/commit/ae6d14a9a0ceb2363b6c4ef66b98e7f15f7460fd))

## [5.23.0](https://github.com/dryvist/homelab-contracts/compare/v5.22.0...v5.23.0) (2026-10-25)


### Features

* **agent_callers:** classify each caller by consumer class ([#226](https://github.com/dryvist/homelab-contracts/issues/226)) ([8653a26](https://github.com/dryvist/homelab-contracts/commit/8653a26ca81a4ed315c1dc27b43f787468c6ad0f))

## [5.22.0](https://github.com/dryvist/homelab-contracts/compare/v5.21.1...v5.22.0) (2026-10-25)


### Features

* **alias-parity:** check consumer names against the router's served names ([#224](https://github.com/dryvist/homelab-contracts/issues/224)) ([5280795](https://github.com/dryvist/homelab-contracts/commit/52807957435ea3ec3f2244ce35e2dbff62776ca3))

## [5.21.1](https://github.com/dryvist/homelab-contracts/compare/v5.21.0...v5.21.1) (2026-10-25)


### Bug Fixes

* **ansible:** release-manage the dryvist.homelab collection version ([#222](https://github.com/dryvist/homelab-contracts/issues/222)) ([8ac3e9a](https://github.com/dryvist/homelab-contracts/commit/8ac3e9a76545c6702a18b53c8becf1c4d2eed444))

## [5.21.0](https://github.com/dryvist/homelab-contracts/compare/v5.20.0...v5.21.0) (2026-10-25)


### Features

* **lanes:** record the router's legacy consumer aliases in the vocabulary ([#220](https://github.com/dryvist/homelab-contracts/issues/220)) ([ea458de](https://github.com/dryvist/homelab-contracts/commit/ea458de91f1a3f02f7360b242f137057d637f314))

## [5.20.0](https://github.com/dryvist/homelab-contracts/compare/v5.19.2...v5.20.0) (2026-10-25)


### Features

* **contracts:** add a shared lane-alias parity check ([#218](https://github.com/dryvist/homelab-contracts/issues/218)) ([1141e88](https://github.com/dryvist/homelab-contracts/commit/1141e88e9c2aa6f85844789330f1798bafa28590))

## [5.19.2](https://github.com/dryvist/homelab-contracts/compare/v5.19.1...v5.19.2) (2026-10-25)


### Bug Fixes

* **agent_callers:** compare the registry schema version as an integer ([#216](https://github.com/dryvist/homelab-contracts/issues/216)) ([2a3e73e](https://github.com/dryvist/homelab-contracts/commit/2a3e73eea22ed54a29414e56c91dc973483f0ea8))

## [5.19.1](https://github.com/dryvist/homelab-contracts/compare/v5.19.0...v5.19.1) (2026-10-25)


### Bug Fixes

* **contracts:** restore the snapshot and lanes contract checks ([#214](https://github.com/dryvist/homelab-contracts/issues/214)) ([bcafc54](https://github.com/dryvist/homelab-contracts/commit/bcafc543f4a75c87dab5f84f2117954574db6246))

## [5.19.0](https://github.com/dryvist/homelab-contracts/compare/v5.18.1...v5.19.0) (2026-10-25)


### Features

* **inventory:** publish optional workstation identities ([#212](https://github.com/dryvist/homelab-contracts/issues/212)) ([bee6814](https://github.com/dryvist/homelab-contracts/commit/bee68147e71f611ff823809b114dbea54dfc2ae1))

## [5.18.1](https://github.com/dryvist/homelab-contracts/compare/v5.18.0...v5.18.1) (2026-10-25)


### Bug Fixes

* **agent-callers:** trust the Antigravity caller ([#210](https://github.com/dryvist/homelab-contracts/issues/210)) ([5a67972](https://github.com/dryvist/homelab-contracts/commit/5a679720f8ebe48098939c90efefa017b54effa7))

## [5.18.0](https://github.com/dryvist/homelab-contracts/compare/v5.17.0...v5.18.0) (2026-10-24)


### Features

* **agent_callers:** add the harness caller and trust tier registry ([#208](https://github.com/dryvist/homelab-contracts/issues/208)) ([4648b28](https://github.com/dryvist/homelab-contracts/commit/4648b28bc046c1f5eb0ff8f0720716df5bed88e9))

## [5.17.0](https://github.com/dryvist/homelab-contracts/compare/v5.16.0...v5.17.0) (2026-10-24)


### Features

* **llm_roles:** publish the router lane vocabulary from lanes.json ([#206](https://github.com/dryvist/homelab-contracts/issues/206)) ([e20cf86](https://github.com/dryvist/homelab-contracts/commit/e20cf86c081e3007d4d1a752a526f61e0bbcd8ac))

## [5.16.0](https://github.com/dryvist/homelab-contracts/compare/v5.15.0...v5.16.0) (2026-10-24)


### Features

* **llm_roles:** add the standard and critical lanes and check role names ([#204](https://github.com/dryvist/homelab-contracts/issues/204)) ([8c90698](https://github.com/dryvist/homelab-contracts/commit/8c90698355059e5176c8659f2c0b80470060892d))

## [5.15.0](https://github.com/dryvist/homelab-contracts/compare/v5.14.2...v5.15.0) (2026-10-22)


### Features

* add K2 Horizon trial catalog profiles ([#202](https://github.com/dryvist/homelab-contracts/issues/202)) ([36399e1](https://github.com/dryvist/homelab-contracts/commit/36399e13be5d9b1152e3bd60f5f22e8d9deb95cc))

## [5.14.2](https://github.com/dryvist/homelab-contracts/compare/v5.14.1...v5.14.2) (2026-10-20)


### Bug Fixes

* **cribl_packs:** template the release label when the GitHub read is skipped ([#200](https://github.com/dryvist/homelab-contracts/issues/200)) ([d9aceaf](https://github.com/dryvist/homelab-contracts/commit/d9aceafca2aef43841f12009c226944d03267f33))

## [5.14.1](https://github.com/dryvist/homelab-contracts/compare/v5.14.0...v5.14.1) (2026-10-20)


### Bug Fixes

* **cribl_packs:** read the pack manifest and releases under --check ([#198](https://github.com/dryvist/homelab-contracts/issues/198)) ([bd171d9](https://github.com/dryvist/homelab-contracts/commit/bd171d9efc8eca8c656789743136cf93372895ea))

## [5.14.0](https://github.com/dryvist/homelab-contracts/compare/v5.13.1...v5.14.0) (2026-10-20)


### Features

* **cribl-edge:** parse Proxmox task UPIDs ([#196](https://github.com/dryvist/homelab-contracts/issues/196)) ([803d454](https://github.com/dryvist/homelab-contracts/commit/803d4547657f6b6cebd3d61fd0a7d86c6f75662d))

## [5.13.1](https://github.com/dryvist/homelab-contracts/compare/v5.13.0...v5.13.1) (2026-10-18)


### Bug Fixes

* **flow-lock:** take over soft-deleted leases and bound every retry ([#194](https://github.com/dryvist/homelab-contracts/issues/194)) ([6c8bd1d](https://github.com/dryvist/homelab-contracts/commit/6c8bd1d3ae1ca5c7caaccb5cc41c471afcf866eb))

## [5.13.0](https://github.com/dryvist/homelab-contracts/compare/v5.12.0...v5.13.0) (2026-10-17)


### Features

* add Qwen3.8 131k catalog profile ([#192](https://github.com/dryvist/homelab-contracts/issues/192)) ([b53c470](https://github.com/dryvist/homelab-contracts/commit/b53c470326843b2eff3cff4e4d0338cca9528639))

## [5.12.0](https://github.com/dryvist/homelab-contracts/compare/v5.11.1...v5.12.0) (2026-10-17)


### Features

* add Nemotron Bolt GGUF profile limits ([14e576b](https://github.com/dryvist/homelab-contracts/commit/14e576b15b2417f1d0bcaab6b557f3753fc72a28))
* add Nemotron Bolt GGUF profile limits ([#190](https://github.com/dryvist/homelab-contracts/issues/190)) ([bc69e45](https://github.com/dryvist/homelab-contracts/commit/bc69e455462cad378f8117ca21d37bae6cfd8d2d))
* set Nemotron Bolt catalog admission limits ([d3b8f45](https://github.com/dryvist/homelab-contracts/commit/d3b8f4574490dafd77a5916c1238e206e0818caa))

## [5.11.1](https://github.com/dryvist/homelab-contracts/compare/v5.11.0...v5.11.1) (2026-10-17)


### Bug Fixes

* **llm-roles:** allow ZDR judge egress ([#187](https://github.com/dryvist/homelab-contracts/issues/187)) ([86e3474](https://github.com/dryvist/homelab-contracts/commit/86e3474ed4b5f08b3b73190ee1ed5b2dd3c7f37b))

## [5.11.0](https://github.com/dryvist/homelab-contracts/compare/v5.10.0...v5.11.0) (2026-10-17)


### Features

* **llm:** allow the llm index in Cribl Edge outputs ([#182](https://github.com/dryvist/homelab-contracts/issues/182)) ([89c2d90](https://github.com/dryvist/homelab-contracts/commit/89c2d90de345b2e2f0c9cafcea6fec3cda8ff7ee))

## [5.10.0](https://github.com/dryvist/homelab-contracts/compare/v5.9.0...v5.10.0) (2026-10-16)


### Features

* **llm-model-catalog:** add OpenCode Go models ([daca57d](https://github.com/dryvist/homelab-contracts/commit/daca57def8ab7a96c62eb8502bc26a8266a0d633))
* **router-key-catalog:** publish inference-direct-only key ([188a468](https://github.com/dryvist/homelab-contracts/commit/188a46840f24a1b7c63ab9d427822133e3fff981))
* **router:** add OpenCode models and direct-inference key catalog ([#180](https://github.com/dryvist/homelab-contracts/issues/180)) ([dd317c4](https://github.com/dryvist/homelab-contracts/commit/dd317c48f203303bf226a1478aad2c0e8b8c4021))

## [5.9.0](https://github.com/dryvist/homelab-contracts/compare/v5.8.1...v5.9.0) (2026-10-15)


### Features

* **llm-roles:** serve the workstation small roles from Qwen3.5-9B ([#178](https://github.com/dryvist/homelab-contracts/issues/178)) ([6250146](https://github.com/dryvist/homelab-contracts/commit/6250146d8024c960eebb21a458ad754a15f348ba))

## [5.8.1](https://github.com/dryvist/homelab-contracts/compare/v5.8.0...v5.8.1) (2026-10-14)


### Bug Fixes

* **flow-lock:** treat revoke of an already-consumed secret_id as success ([#176](https://github.com/dryvist/homelab-contracts/issues/176)) ([bd90d29](https://github.com/dryvist/homelab-contracts/commit/bd90d29473ce07e2892efeffb46eab2fca72ba3c))

## [5.8.0](https://github.com/dryvist/homelab-contracts/compare/v5.7.0...v5.8.0) (2026-10-13)


### Features

* **cribl_edge:** match NVMe controller faults and forward Edge metrics to Stream ([#170](https://github.com/dryvist/homelab-contracts/issues/170)) ([2286c2e](https://github.com/dryvist/homelab-contracts/commit/2286c2ef8ef29860a1f17eec64ba0671000295cd))

## [5.7.0](https://github.com/dryvist/homelab-contracts/compare/v5.6.0...v5.7.0) (2026-10-13)


### Features

* **llm-model-catalog:** add OpenCode Go flash models ([#173](https://github.com/dryvist/homelab-contracts/issues/173)) ([fe6a936](https://github.com/dryvist/homelab-contracts/commit/fe6a93600198ad44e9c895d3972217f8f9de1f02))

## [5.6.0](https://github.com/dryvist/homelab-contracts/compare/v5.5.0...v5.6.0) (2026-10-13)


### Features

* **cribl:** add the MLX, internal telemetry and Edge host metrics Stream packs ([#168](https://github.com/dryvist/homelab-contracts/issues/168)) ([dc116da](https://github.com/dryvist/homelab-contracts/commit/dc116daad40a9796c2164883cd9afaf17a4155bd))

## [5.5.0](https://github.com/dryvist/homelab-contracts/compare/v5.4.0...v5.5.0) (2026-10-12)


### Features

* **schemas:** declare agents and hermes_agents in ansible-inventory 2.4.0 ([#165](https://github.com/dryvist/homelab-contracts/issues/165)) ([a9a25cc](https://github.com/dryvist/homelab-contracts/commit/a9a25cc13dd6a069e1e1605ce4ab68df57e26704))

## [5.4.0](https://github.com/dryvist/homelab-contracts/compare/v5.3.1...v5.4.0) (2026-10-11)


### Features

* **cribl_edge:** route Proxmox nodes, match NVMe errors, ship Edge metrics ([#162](https://github.com/dryvist/homelab-contracts/issues/162)) ([228c5a7](https://github.com/dryvist/homelab-contracts/commit/228c5a7019806a4cde456b939e12da22619cebd5))
* **cribl_edge:** route pve-* hosts to os_proxmox, match NVMe errors, ship Edge internal metrics ([c2f72e1](https://github.com/dryvist/homelab-contracts/commit/c2f72e192dbc33ab41892de3bc8de36d80a17785))

## [5.3.1](https://github.com/dryvist/homelab-contracts/compare/v5.3.0...v5.3.1) (2026-10-11)


### Bug Fixes

* **syslog-forwarder:** forward imfile inputs without writing local syslog ([#159](https://github.com/dryvist/homelab-contracts/issues/159)) ([ea72bc4](https://github.com/dryvist/homelab-contracts/commit/ea72bc4f26f8ed94a461d010ef355b2d2213f761))

## [5.3.0](https://github.com/dryvist/homelab-contracts/compare/v5.2.0...v5.3.0) (2026-10-10)


### Features

* **llm-model-catalog:** add the codex-ci-model entry ([#146](https://github.com/dryvist/homelab-contracts/issues/146)) ([92c5de3](https://github.com/dryvist/homelab-contracts/commit/92c5de3981af846d37163bcc41486006028bd0c8))

## [5.2.0](https://github.com/dryvist/homelab-contracts/compare/v5.1.1...v5.2.0) (2026-10-10)


### Features

* **catalog:** add openrouter free and auto model limits ([#142](https://github.com/dryvist/homelab-contracts/issues/142)) ([218aec3](https://github.com/dryvist/homelab-contracts/commit/218aec3fb0b259a4bc30078aa266bb5ad3e27aaa))

## [5.1.1](https://github.com/dryvist/homelab-contracts/compare/v5.1.0...v5.1.1) (2026-10-09)


### Bug Fixes

* **roles:** keep Stage 0 models out of the Mac host sets ([8c9b31a](https://github.com/dryvist/homelab-contracts/commit/8c9b31a4fbacd26ca62b79c9705d9eccfef6ba20))
* **roles:** keep Stage 0 models out of the Mac host sets ([1471b37](https://github.com/dryvist/homelab-contracts/commit/1471b37278154c02ebffcea62439b65a923a7245))

## [5.1.0](https://github.com/dryvist/homelab-contracts/compare/v5.0.0...v5.1.0) (2026-10-08)


### Features

* **catalog:** add hermes-cloud GLM 5.3 flash entries ([a2996df](https://github.com/dryvist/homelab-contracts/commit/a2996df67bb7347d07965ff8ac256c5cfd4477f5))
* **catalog:** add hermes-cloud GLM 5.3 flash entries ([064fa0d](https://github.com/dryvist/homelab-contracts/commit/064fa0d037aed52ffdaa993fa21333308d52aa7b))

## [5.0.0](https://github.com/dryvist/homelab-contracts/compare/v4.0.0...v5.0.0) (2026-10-07)


### ⚠ BREAKING CHANGES

* Remove program key catalog projections and generated aliases.
* **ansible:** remove service_deadman from the collection ([#98](https://github.com/dryvist/homelab-contracts/issues/98))

### Features

* accept DHCP-first container fields (mac, reserved_ip, FQDN ip) ([#7](https://github.com/dryvist/homelab-contracts/issues/7)) ([cc1b7a0](https://github.com/dryvist/homelab-contracts/commit/cc1b7a02dad07545d8308198aa55649db2b7697f))
* add review-thread-resolver caller for instant bot-thread resolution ([#20](https://github.com/dryvist/homelab-contracts/issues/20)) ([b686a9b](https://github.com/dryvist/homelab-contracts/commit/b686a9bfc98f1fb7a9e0b18ec2cb836d0bcbe515))
* add shared model limits to the catalog ([#110](https://github.com/dryvist/homelab-contracts/issues/110)) ([3f613aa](https://github.com/dryvist/homelab-contracts/commit/3f613aadadc0c44e97b8a1e316e100ec085bd815))
* add shared router key catalog ([d9b1dd9](https://github.com/dryvist/homelab-contracts/commit/d9b1dd94d1f36030b82d4e9390c74fb786ab9877))
* add shared router key catalog ([6c7769c](https://github.com/dryvist/homelab-contracts/commit/6c7769c74c0f509adca2cca7a573ba177eb6205b))
* **ansible:** add shared converge wall-clock budget gate ([#89](https://github.com/dryvist/homelab-contracts/issues/89)) ([5325b85](https://github.com/dryvist/homelab-contracts/commit/5325b85229e7d310fc996793559a3e0997f46b89))
* **ansible:** promote cribl_edge and cribl_packs to shared roles ([#48](https://github.com/dryvist/homelab-contracts/issues/48)) ([01e42fa](https://github.com/dryvist/homelab-contracts/commit/01e42fafa33ec0a2be62d2f4225ad2029153e06a))
* **ansible:** promote seven shared roles into the collection ([#66](https://github.com/dryvist/homelab-contracts/issues/66)) ([2d03604](https://github.com/dryvist/homelab-contracts/commit/2d036041a2c4d871a57a3babfceb604803749226))
* catalog Stage 0 checkpoint provenance ([d7f585f](https://github.com/dryvist/homelab-contracts/commit/d7f585f20e774a651511a2f731f7791de9f97f23))
* catalog Stage 0 checkpoint provenance ([bff120c](https://github.com/dryvist/homelab-contracts/commit/bff120cd3a5784c9c8a863dfc5e3f0224b479cc8))
* **catalog:** add Stage 0 role and host mappings ([cd925ea](https://github.com/dryvist/homelab-contracts/commit/cd925eadc3dde5f29a80cb6fe262ea1b7c054ed6))
* **converge_telemetry:** add a shared converge-freshness callback plugin ([#86](https://github.com/dryvist/homelab-contracts/issues/86)) ([ee8d1dd](https://github.com/dryvist/homelab-contracts/commit/ee8d1ddc387bf4877a2b4ef7ea25cb26dd1cf181))
* **cribl_edge:** decompose the os catch-all index by host ([#54](https://github.com/dryvist/homelab-contracts/issues/54)) ([1e5bac0](https://github.com/dryvist/homelab-contracts/commit/1e5bac0088693091e7ccbc7e794229addf5eea17))
* **cribl_edge:** enable GPU metrics and add a Stream S2S metrics output ([#87](https://github.com/dryvist/homelab-contracts/issues/87)) ([2895b6c](https://github.com/dryvist/homelab-contracts/commit/2895b6c41b89e0a4d02bc3c4d91cddecb7023346))
* **cribl_edge:** opt-in scrape of local node_exporter hardware sensors ([#125](https://github.com/dryvist/homelab-contracts/issues/125)) ([469cd58](https://github.com/dryvist/homelab-contracts/commit/469cd58dbf3c8d94eab341c1dceff0a41354aede))
* **cribl_edge:** optional UniFi IPS/IDS fan-out to Slack and Zammad ([#91](https://github.com/dryvist/homelab-contracts/issues/91)) ([63396ad](https://github.com/dryvist/homelab-contracts/commit/63396adbfd51e2bfff099749faade70548525d97))
* **cribl_edge:** route host metrics to Splunk via the Edge's own collector ([#56](https://github.com/dryvist/homelab-contracts/issues/56)) ([3356d60](https://github.com/dryvist/homelab-contracts/commit/3356d6095040f59887e553948e6cd0a84cb85bc5))
* **cribl:** add Cribl version catalog ([#104](https://github.com/dryvist/homelab-contracts/issues/104)) ([2dfae71](https://github.com/dryvist/homelab-contracts/commit/2dfae712ff90e16d73dfc95ec504000dd644dc6e))
* **deployment-json:** refuse a put that drops containers keys ([#46](https://github.com/dryvist/homelab-contracts/issues/46)) ([c866606](https://github.com/dryvist/homelab-contracts/commit/c8666062465076c5565693954947fdc4bfa25eee))
* flow-lock global lease tooling + shared inventory_resolve role ([#19](https://github.com/dryvist/homelab-contracts/issues/19)) ([132758f](https://github.com/dryvist/homelab-contracts/commit/132758f9c069b1ab41adbec2ce362597085477a5))
* **flow-lock:** add per-call AppRole token command ([#119](https://github.com/dryvist/homelab-contracts/issues/119)) ([86bd2a7](https://github.com/dryvist/homelab-contracts/commit/86bd2a767fb53c538db7e3f5199b2212086ea9aa))
* initial schema for ansible_inventory.json v1.0.0 ([#1](https://github.com/dryvist/homelab-contracts/issues/1)) ([8063581](https://github.com/dryvist/homelab-contracts/commit/8063581a7fc6503a23203e7850c2d615f4db18eb))
* **inventory_resolve:** detect when an apply is owed before a converge ([#62](https://github.com/dryvist/homelab-contracts/issues/62)) ([eb4d69b](https://github.com/dryvist/homelab-contracts/commit/eb4d69b489e8ad1e49f65d2dfc91d170ca7a77cb))
* **inventory:** add workstation_connections and ingress fqdn/host_aliases/tls_domains ([#94](https://github.com/dryvist/homelab-contracts/issues/94)) ([324b59d](https://github.com/dryvist/homelab-contracts/commit/324b59dd70c5bd5f145f28ea6ab4aa070f55fae9))
* **inventory:** validate node capability tags ([068cfe4](https://github.com/dryvist/homelab-contracts/commit/068cfe47880c00525d33d317029d242114007059))
* **llm_model_catalog:** add shared GGUF catalog role ([#90](https://github.com/dryvist/homelab-contracts/issues/90)) ([767b8ff](https://github.com/dryvist/homelab-contracts/commit/767b8ff7c77ab188ca5dbb92289683b902c39bec))
* **llm_roles:** add canonical model-role map role and schema ([#92](https://github.com/dryvist/homelab-contracts/issues/92)) ([51589f6](https://github.com/dryvist/homelab-contracts/commit/51589f6ae819bdf1d50870801c9e6ac87a44e0de))
* **llm-roles:** judge role egress none -&gt; estate ([#96](https://github.com/dryvist/homelab-contracts/issues/96)) ([8204ff0](https://github.com/dryvist/homelab-contracts/commit/8204ff0ba00e5d88f1e5100f637e930063b88b27))
* migrate inventory resolution to OpenBao and RustFS ([#38](https://github.com/dryvist/homelab-contracts/issues/38)) ([285f428](https://github.com/dryvist/homelab-contracts/commit/285f428a30c39edcbba513165389bac43bb2b92f))
* **model-catalog:** add MLX swap profile limits ([1413a47](https://github.com/dryvist/homelab-contracts/commit/1413a47812542a7453c27505a0f3e73bbd56265c))
* **model-catalog:** add shared serving limits ([44f9f2b](https://github.com/dryvist/homelab-contracts/commit/44f9f2be21b8be077bb394f9710f4341edca258a))
* **openbao_secrets:** accept an operator AppRole pair as the last fallback ([#84](https://github.com/dryvist/homelab-contracts/issues/84)) ([1722a3b](https://github.com/dryvist/homelab-contracts/commit/1722a3b28192b04449be19c376704f2db6ac95bb))
* **openbao_secrets:** read generic SECRET_STORE_* names first ([b7de356](https://github.com/dryvist/homelab-contracts/commit/b7de356116ff69b4324be1cdfd9530f99082acd2))
* **openbao_secrets:** read generic SECRET_STORE_* names first ([77b91e1](https://github.com/dryvist/homelab-contracts/commit/77b91e1c50ca99348a86cdfbeee75c48daacde95))
* publish only the benchmark router key ([aa9022c](https://github.com/dryvist/homelab-contracts/commit/aa9022c5be96fc5148403b7f505f0d97844d3c97))
* publish the shared model catalog as JSON profiles ([#112](https://github.com/dryvist/homelab-contracts/issues/112)) ([8e66995](https://github.com/dryvist/homelab-contracts/commit/8e669950f9387ab6e4597b0521ecf070af39b9cd))
* **schemas:** reconcile ansible-inventory v2 and add nautobot-export-v1 ([096ee54](https://github.com/dryvist/homelab-contracts/commit/096ee54151e0df774a71cb91e80bdf79839e130f))


### Bug Fixes

* **ansible:** install Cribl Edge from the rolling latest release ([#50](https://github.com/dryvist/homelab-contracts/issues/50)) ([6ac94ab](https://github.com/dryvist/homelab-contracts/commit/6ac94ab28b6d546d105e08a7b585aee8e22d97f6))
* **ansible:** remove service_deadman from the collection ([#98](https://github.com/dryvist/homelab-contracts/issues/98)) ([dd4e317](https://github.com/dryvist/homelab-contracts/commit/dd4e3171840071ef4db31969549744e2a21850a9))
* **ansible:** resolve Cribl latest via the dl/latest CDN pointer ([#52](https://github.com/dryvist/homelab-contracts/issues/52)) ([5cdb9f0](https://github.com/dryvist/homelab-contracts/commit/5cdb9f0131ee38ab3fa6c113e5b17de517b056c4))
* **catalog:** restore lineage for squashed mlx profile commit 2f397694 ([960c483](https://github.com/dryvist/homelab-contracts/commit/960c4831bafe07cb696158ac5308965dccf0ce9d))
* **catalog:** validate backend capacity profiles ([#114](https://github.com/dryvist/homelab-contracts/issues/114)) ([850d4b6](https://github.com/dryvist/homelab-contracts/commit/850d4b60aa661ac55ea5884693266f78cc4bf307))
* **converge_gate:** keep the cap task name within 120 columns ([#101](https://github.com/dryvist/homelab-contracts/issues/101)) ([4193022](https://github.com/dryvist/homelab-contracts/commit/41930223c704c571f9c0f97856a0b9624ae58765))
* **cribl_edge:** apply the queued restart before cribl_packs ends the host ([#127](https://github.com/dryvist/homelab-contracts/issues/127)) ([b6ca769](https://github.com/dryvist/homelab-contracts/commit/b6ca7699875cc885a749cb3e7003fc0a718aa981))
* **cribl-packs:** wrap release URL expression ([#108](https://github.com/dryvist/homelab-contracts/issues/108)) ([97bfd2e](https://github.com/dryvist/homelab-contracts/commit/97bfd2e1b004ff36e2f2b7ff37064bb4789ac3d9))
* **deployment-json:** default the object location instead of demanding it ([#59](https://github.com/dryvist/homelab-contracts/issues/59)) ([3454b7d](https://github.com/dryvist/homelab-contracts/commit/3454b7dccb763cd61a91df476b97880343562e4d))
* **deployment-json:** preserve edit cleanup state ([#53](https://github.com/dryvist/homelab-contracts/issues/53)) ([#70](https://github.com/dryvist/homelab-contracts/issues/70)) ([80ebe92](https://github.com/dryvist/homelab-contracts/commit/80ebe92a7de92f472f54dc4695adcebac9eb5e12))
* **docker_engine:** re-align the shared role with its ansible-proxmox-apps copy ([8c5a044](https://github.com/dryvist/homelab-contracts/commit/8c5a044c8f6d1e357354fc250542fa2274eeeaf2))
* **docker_engine:** re-align the shared role with its ansible-proxmox-apps copy ([3bcf3b6](https://github.com/dryvist/homelab-contracts/commit/3bcf3b66ac47c0f5db090cc57dff3eb8cbc63b0d))
* **flow-lock:** skip revoking a single-use secret_id the login consumed ([#121](https://github.com/dryvist/homelab-contracts/issues/121)) ([a7b738a](https://github.com/dryvist/homelab-contracts/commit/a7b738aa99e0d84d7b536d91f8f6e287c4c6be8b))
* **inventory_resolve:** report the real reason, on every failure path ([#58](https://github.com/dryvist/homelab-contracts/issues/58)) ([c5e139c](https://github.com/dryvist/homelab-contracts/commit/c5e139cb7ccb286016020dd85c2f1d9c3b5a376f))
* **inventory_resolve:** say what actually failed instead of guessing ([#57](https://github.com/dryvist/homelab-contracts/issues/57)) ([d700771](https://github.com/dryvist/homelab-contracts/commit/d7007718f1532fb29dc920e7e53664676fe31734))
* **inventory:** ingress rows may carry response_header_timeout ([#78](https://github.com/dryvist/homelab-contracts/issues/78)) ([9ad5ba2](https://github.com/dryvist/homelab-contracts/commit/9ad5ba235509d5c123cfc7a453b40afd9fed6014))
* mint flow-lock credentials through approle-issuer ([62b7250](https://github.com/dryvist/homelab-contracts/commit/62b72502177895f302c27755cea7ff8b80ea07d0))
* **model-catalog:** add Vulkan timeout profiles ([2f39769](https://github.com/dryvist/homelab-contracts/commit/2f3976946e9bf9a8c7a346a88a4ef582badb11bf))
* **model-catalog:** align Codex subscription timeout ([2cfc229](https://github.com/dryvist/homelab-contracts/commit/2cfc22979bc500f184a214c5038ab29fdef49582))
* **model-catalog:** keep MLX swap block size optional ([f2cf27f](https://github.com/dryvist/homelab-contracts/commit/f2cf27faa41844fca875cd0a523dd483f615ddab))
* **model-catalog:** project role concurrency from catalog ([d17592b](https://github.com/dryvist/homelab-contracts/commit/d17592b53a4acf0a6fb32a7e5b817b7ad360a810))
* **openbao_secrets:** resolve OPENBAO_APPROLE_&lt;DOMAIN&gt; pairs before the legacy names ([#100](https://github.com/dryvist/homelab-contracts/issues/100)) ([8454c14](https://github.com/dryvist/homelab-contracts/commit/8454c141b4417b6bc387a41ff5dcfad19d596444))
* **openbao_secrets:** stop the delegated publish escalating on the control node ([#68](https://github.com/dryvist/homelab-contracts/issues/68)) ([ab9c784](https://github.com/dryvist/homelab-contracts/commit/ab9c78429195c98da52cb45c964e41ca825e9986))
* **renovate:** drop stale shadowed renovate.json5 ([#15](https://github.com/dryvist/homelab-contracts/issues/15)) ([0fcf006](https://github.com/dryvist/homelab-contracts/commit/0fcf006de92519cda184c7ece41d371837b96d2d))
* route Edge traces to Langfuse and Phoenix ([#106](https://github.com/dryvist/homelab-contracts/issues/106)) ([ded7355](https://github.com/dryvist/homelab-contracts/commit/ded735510ac3d706b19c90d830a96e03f1a08e14))
* **schema:** add frozen inventory snapshot ([d2b4142](https://github.com/dryvist/homelab-contracts/commit/d2b414202678b8099e3dc971b0f7f1f426bb9217))
* **schemas:** resync service-ports.yaml with terraform-proxmox constants ([#17](https://github.com/dryvist/homelab-contracts/issues/17)) ([96273d8](https://github.com/dryvist/homelab-contracts/commit/96273d83cf350ae51d0091e79172a1c0062e0ec0))
* **service_deadman:** build the ntfy URL from the ingress subdomain ([5830aa4](https://github.com/dryvist/homelab-contracts/commit/5830aa4121857d748b3903e628e26b91d2d90a81))
* **service_deadman:** build the ntfy URL from the ingress subdomain ([c803a0c](https://github.com/dryvist/homelab-contracts/commit/c803a0ca88c898b83a11d65b63eb886ac32ee2bc))

## [3.8.0](https://github.com/dryvist/homelab-contracts/compare/v3.7.0...v3.8.0) (2026-10-07)


### Features

* catalog Stage 0 checkpoint provenance ([d7f585f](https://github.com/dryvist/homelab-contracts/commit/d7f585f20e774a651511a2f731f7791de9f97f23))

## [3.7.0](https://github.com/dryvist/homelab-contracts/compare/v3.6.1...v3.7.0) (2026-10-07)


### Features

* add shared router key catalog ([d9b1dd9](https://github.com/dryvist/homelab-contracts/commit/d9b1dd94d1f36030b82d4e9390c74fb786ab9877))
* add shared router key catalog ([6c7769c](https://github.com/dryvist/homelab-contracts/commit/6c7769c74c0f509adca2cca7a573ba177eb6205b))

## [3.6.1](https://github.com/dryvist/homelab-contracts/compare/v3.6.0...v3.6.1) (2026-10-07)


### Bug Fixes

* **cribl_edge:** apply the queued restart before cribl_packs ends the host ([#127](https://github.com/dryvist/homelab-contracts/issues/127)) ([b6ca769](https://github.com/dryvist/homelab-contracts/commit/b6ca7699875cc885a749cb3e7003fc0a718aa981))

## [3.6.0](https://github.com/dryvist/homelab-contracts/compare/v3.5.2...v3.6.0) (2026-10-07)


### Features

* **cribl_edge:** opt-in scrape of local node_exporter hardware sensors ([#125](https://github.com/dryvist/homelab-contracts/issues/125)) ([469cd58](https://github.com/dryvist/homelab-contracts/commit/469cd58dbf3c8d94eab341c1dceff0a41354aede))

## [3.5.2](https://github.com/dryvist/homelab-contracts/compare/v3.5.1...v3.5.2) (2026-10-06)


### Bug Fixes

* **catalog:** restore lineage for squashed mlx profile commit 2f397694 ([960c483](https://github.com/dryvist/homelab-contracts/commit/960c4831bafe07cb696158ac5308965dccf0ce9d))

## [3.5.1](https://github.com/dryvist/homelab-contracts/compare/v3.5.0...v3.5.1) (2026-10-06)


### Bug Fixes

* **flow-lock:** skip revoking a single-use secret_id the login consumed ([#121](https://github.com/dryvist/homelab-contracts/issues/121)) ([a7b738a](https://github.com/dryvist/homelab-contracts/commit/a7b738aa99e0d84d7b536d91f8f6e287c4c6be8b))

## [3.5.0](https://github.com/dryvist/homelab-contracts/compare/v3.4.2...v3.5.0) (2026-10-05)


### Features

* **flow-lock:** add per-call AppRole token command ([#119](https://github.com/dryvist/homelab-contracts/issues/119)) ([86bd2a7](https://github.com/dryvist/homelab-contracts/commit/86bd2a767fb53c538db7e3f5199b2212086ea9aa))

## [3.4.2](https://github.com/dryvist/homelab-contracts/compare/v3.4.1...v3.4.2) (2026-10-05)


### Bug Fixes

* mint flow-lock credentials through approle-issuer ([62b7250](https://github.com/dryvist/homelab-contracts/commit/62b72502177895f302c27755cea7ff8b80ea07d0))

## [3.4.1](https://github.com/dryvist/homelab-contracts/compare/v3.4.0...v3.4.1) (2026-10-05)


### Bug Fixes

* **catalog:** validate backend capacity profiles ([#114](https://github.com/dryvist/homelab-contracts/issues/114)) ([850d4b6](https://github.com/dryvist/homelab-contracts/commit/850d4b60aa661ac55ea5884693266f78cc4bf307))

## [3.4.0](https://github.com/dryvist/homelab-contracts/compare/v3.3.0...v3.4.0) (2026-10-04)


### Features

* publish the shared model catalog as JSON profiles ([#112](https://github.com/dryvist/homelab-contracts/issues/112)) ([8e66995](https://github.com/dryvist/homelab-contracts/commit/8e669950f9387ab6e4597b0521ecf070af39b9cd))

## [3.3.0](https://github.com/dryvist/homelab-contracts/compare/v3.2.2...v3.3.0) (2026-10-04)


### Features

* add shared model limits to the catalog ([#110](https://github.com/dryvist/homelab-contracts/issues/110)) ([3f613aa](https://github.com/dryvist/homelab-contracts/commit/3f613aadadc0c44e97b8a1e316e100ec085bd815))

## [3.2.2](https://github.com/dryvist/homelab-contracts/compare/v3.2.1...v3.2.2) (2026-10-04)


### Bug Fixes

* **cribl-packs:** wrap release URL expression ([#108](https://github.com/dryvist/homelab-contracts/issues/108)) ([97bfd2e](https://github.com/dryvist/homelab-contracts/commit/97bfd2e1b004ff36e2f2b7ff37064bb4789ac3d9))

## [3.2.1](https://github.com/dryvist/homelab-contracts/compare/v3.2.0...v3.2.1) (2026-10-04)


### Bug Fixes

* route Edge traces to Langfuse and Phoenix ([#106](https://github.com/dryvist/homelab-contracts/issues/106)) ([ded7355](https://github.com/dryvist/homelab-contracts/commit/ded735510ac3d706b19c90d830a96e03f1a08e14))

## [3.2.0](https://github.com/dryvist/homelab-contracts/compare/v3.1.0...v3.2.0) (2026-10-04)


### Features

* **cribl:** add Cribl version catalog ([#104](https://github.com/dryvist/homelab-contracts/issues/104)) ([2dfae71](https://github.com/dryvist/homelab-contracts/commit/2dfae712ff90e16d73dfc95ec504000dd644dc6e))

## [3.1.0](https://github.com/dryvist/homelab-contracts/compare/v3.0.0...v3.1.0) (2026-10-03)


### Features

* **openbao_secrets:** read generic SECRET_STORE_* names first ([b7de356](https://github.com/dryvist/homelab-contracts/commit/b7de356116ff69b4324be1cdfd9530f99082acd2))
* **openbao_secrets:** read generic SECRET_STORE_* names first ([77b91e1](https://github.com/dryvist/homelab-contracts/commit/77b91e1c50ca99348a86cdfbeee75c48daacde95))

## [3.0.0](https://github.com/dryvist/homelab-contracts/compare/v2.12.0...v3.0.0) (2026-10-03)


### ⚠ BREAKING CHANGES

* **ansible:** remove service_deadman from the collection ([#98](https://github.com/dryvist/homelab-contracts/issues/98))

### Bug Fixes

* **ansible:** remove service_deadman from the collection ([#98](https://github.com/dryvist/homelab-contracts/issues/98)) ([dd4e317](https://github.com/dryvist/homelab-contracts/commit/dd4e3171840071ef4db31969549744e2a21850a9))
* **converge_gate:** keep the cap task name within 120 columns ([#101](https://github.com/dryvist/homelab-contracts/issues/101)) ([4193022](https://github.com/dryvist/homelab-contracts/commit/41930223c704c571f9c0f97856a0b9624ae58765))
* **openbao_secrets:** resolve OPENBAO_APPROLE_&lt;DOMAIN&gt; pairs before the legacy names ([#100](https://github.com/dryvist/homelab-contracts/issues/100)) ([8454c14](https://github.com/dryvist/homelab-contracts/commit/8454c141b4417b6bc387a41ff5dcfad19d596444))

## [2.12.0](https://github.com/dryvist/homelab-contracts/compare/v2.11.0...v2.12.0) (2026-10-02)


### Features

* **llm-roles:** judge role egress none -&gt; estate ([#96](https://github.com/dryvist/homelab-contracts/issues/96)) ([8204ff0](https://github.com/dryvist/homelab-contracts/commit/8204ff0ba00e5d88f1e5100f637e930063b88b27))

## [2.11.0](https://github.com/dryvist/homelab-contracts/compare/v2.10.0...v2.11.0) (2026-10-02)


### Features

* **inventory:** add workstation_connections and ingress fqdn/host_aliases/tls_domains ([#94](https://github.com/dryvist/homelab-contracts/issues/94)) ([324b59d](https://github.com/dryvist/homelab-contracts/commit/324b59dd70c5bd5f145f28ea6ab4aa070f55fae9))

## [2.10.0](https://github.com/dryvist/homelab-contracts/compare/v2.9.0...v2.10.0) (2026-10-02)


### Features

* **llm_roles:** add canonical model-role map role and schema ([#92](https://github.com/dryvist/homelab-contracts/issues/92)) ([51589f6](https://github.com/dryvist/homelab-contracts/commit/51589f6ae819bdf1d50870801c9e6ac87a44e0de))

## [2.9.0](https://github.com/dryvist/homelab-contracts/compare/v2.8.0...v2.9.0) (2026-10-01)


### Features

* **ansible:** add shared converge wall-clock budget gate ([#89](https://github.com/dryvist/homelab-contracts/issues/89)) ([5325b85](https://github.com/dryvist/homelab-contracts/commit/5325b85229e7d310fc996793559a3e0997f46b89))
* **cribl_edge:** enable GPU metrics and add a Stream S2S metrics output ([#87](https://github.com/dryvist/homelab-contracts/issues/87)) ([2895b6c](https://github.com/dryvist/homelab-contracts/commit/2895b6c41b89e0a4d02bc3c4d91cddecb7023346))
* **cribl_edge:** optional UniFi IPS/IDS fan-out to Slack and Zammad ([#91](https://github.com/dryvist/homelab-contracts/issues/91)) ([63396ad](https://github.com/dryvist/homelab-contracts/commit/63396adbfd51e2bfff099749faade70548525d97))
* **llm_model_catalog:** add shared GGUF catalog role ([#90](https://github.com/dryvist/homelab-contracts/issues/90)) ([767b8ff](https://github.com/dryvist/homelab-contracts/commit/767b8ff7c77ab188ca5dbb92289683b902c39bec))

## [2.8.0](https://github.com/dryvist/homelab-contracts/compare/v2.7.4...v2.8.0) (2026-09-24)


### Features

* **converge_telemetry:** add a shared converge-freshness callback plugin ([#86](https://github.com/dryvist/homelab-contracts/issues/86)) ([ee8d1dd](https://github.com/dryvist/homelab-contracts/commit/ee8d1ddc387bf4877a2b4ef7ea25cb26dd1cf181))
* **openbao_secrets:** accept an operator AppRole pair as the last fallback ([#84](https://github.com/dryvist/homelab-contracts/issues/84)) ([1722a3b](https://github.com/dryvist/homelab-contracts/commit/1722a3b28192b04449be19c376704f2db6ac95bb))

## [2.7.4](https://github.com/dryvist/homelab-contracts/compare/v2.7.3...v2.7.4) (2026-09-20)


### Bug Fixes

* **inventory:** ingress rows may carry response_header_timeout ([#78](https://github.com/dryvist/homelab-contracts/issues/78)) ([9ad5ba2](https://github.com/dryvist/homelab-contracts/commit/9ad5ba235509d5c123cfc7a453b40afd9fed6014))

## [2.7.3](https://github.com/dryvist/homelab-contracts/compare/v2.7.2...v2.7.3) (2026-09-19)


### Bug Fixes

* **docker_engine:** re-align the shared role with its ansible-proxmox-apps copy ([8c5a044](https://github.com/dryvist/homelab-contracts/commit/8c5a044c8f6d1e357354fc250542fa2274eeeaf2))
* **docker_engine:** re-align the shared role with its ansible-proxmox-apps copy ([3bcf3b6](https://github.com/dryvist/homelab-contracts/commit/3bcf3b66ac47c0f5db090cc57dff3eb8cbc63b0d))

## [2.7.2](https://github.com/dryvist/homelab-contracts/compare/v2.7.1...v2.7.2) (2026-09-12)


### Bug Fixes

* **service_deadman:** build the ntfy URL from the ingress subdomain ([5830aa4](https://github.com/dryvist/homelab-contracts/commit/5830aa4121857d748b3903e628e26b91d2d90a81))
* **service_deadman:** build the ntfy URL from the ingress subdomain ([c803a0c](https://github.com/dryvist/homelab-contracts/commit/c803a0ca88c898b83a11d65b63eb886ac32ee2bc))

## [2.7.1](https://github.com/dryvist/homelab-contracts/compare/v2.7.0...v2.7.1) (2026-08-31)


### Bug Fixes

* **deployment-json:** preserve edit cleanup state ([#53](https://github.com/dryvist/homelab-contracts/issues/53)) ([#70](https://github.com/dryvist/homelab-contracts/issues/70)) ([80ebe92](https://github.com/dryvist/homelab-contracts/commit/80ebe92a7de92f472f54dc4695adcebac9eb5e12))

## [2.7.0](https://github.com/dryvist/homelab-contracts/compare/v2.6.0...v2.7.0) (2026-08-09)


### Features

* **ansible:** promote seven shared roles into the collection ([#66](https://github.com/dryvist/homelab-contracts/issues/66)) ([2d03604](https://github.com/dryvist/homelab-contracts/commit/2d036041a2c4d871a57a3babfceb604803749226))


### Bug Fixes

* **openbao_secrets:** stop the delegated publish escalating on the control node ([#68](https://github.com/dryvist/homelab-contracts/issues/68)) ([ab9c784](https://github.com/dryvist/homelab-contracts/commit/ab9c78429195c98da52cb45c964e41ca825e9986))

## [2.6.0](https://github.com/dryvist/homelab-contracts/compare/v2.5.0...v2.6.0) (2026-08-04)


### Features

* **inventory_resolve:** detect when an apply is owed before a converge ([#62](https://github.com/dryvist/homelab-contracts/issues/62)) ([eb4d69b](https://github.com/dryvist/homelab-contracts/commit/eb4d69b489e8ad1e49f65d2dfc91d170ca7a77cb))

## [2.5.0](https://github.com/dryvist/homelab-contracts/compare/v2.4.1...v2.5.0) (2026-07-31)


### Features

* **cribl_edge:** decompose the os catch-all index by host ([#54](https://github.com/dryvist/homelab-contracts/issues/54)) ([1e5bac0](https://github.com/dryvist/homelab-contracts/commit/1e5bac0088693091e7ccbc7e794229addf5eea17))
* **cribl_edge:** route host metrics to Splunk via the Edge's own collector ([#56](https://github.com/dryvist/homelab-contracts/issues/56)) ([3356d60](https://github.com/dryvist/homelab-contracts/commit/3356d6095040f59887e553948e6cd0a84cb85bc5))


### Bug Fixes

* **deployment-json:** default the object location instead of demanding it ([#59](https://github.com/dryvist/homelab-contracts/issues/59)) ([3454b7d](https://github.com/dryvist/homelab-contracts/commit/3454b7dccb763cd61a91df476b97880343562e4d))
* **inventory_resolve:** report the real reason, on every failure path ([#58](https://github.com/dryvist/homelab-contracts/issues/58)) ([c5e139c](https://github.com/dryvist/homelab-contracts/commit/c5e139cb7ccb286016020dd85c2f1d9c3b5a376f))
* **inventory_resolve:** say what actually failed instead of guessing ([#57](https://github.com/dryvist/homelab-contracts/issues/57)) ([d700771](https://github.com/dryvist/homelab-contracts/commit/d7007718f1532fb29dc920e7e53664676fe31734))

## [2.4.1](https://github.com/dryvist/homelab-contracts/compare/v2.4.0...v2.4.1) (2026-07-27)


### Bug Fixes

* **ansible:** install Cribl Edge from the rolling latest release ([#50](https://github.com/dryvist/homelab-contracts/issues/50)) ([6ac94ab](https://github.com/dryvist/homelab-contracts/commit/6ac94ab28b6d546d105e08a7b585aee8e22d97f6))
* **ansible:** resolve Cribl latest via the dl/latest CDN pointer ([#52](https://github.com/dryvist/homelab-contracts/issues/52)) ([5cdb9f0](https://github.com/dryvist/homelab-contracts/commit/5cdb9f0131ee38ab3fa6c113e5b17de517b056c4))

## [2.4.0](https://github.com/dryvist/homelab-contracts/compare/v2.3.0...v2.4.0) (2026-07-27)


### Features

* **ansible:** promote cribl_edge and cribl_packs to shared roles ([#48](https://github.com/dryvist/homelab-contracts/issues/48)) ([01e42fa](https://github.com/dryvist/homelab-contracts/commit/01e42fafa33ec0a2be62d2f4225ad2029153e06a))

## [2.3.0](https://github.com/dryvist/homelab-contracts/compare/v2.2.0...v2.3.0) (2026-07-24)


### Features

* **deployment-json:** refuse a put that drops containers keys ([#46](https://github.com/dryvist/homelab-contracts/issues/46)) ([c866606](https://github.com/dryvist/homelab-contracts/commit/c8666062465076c5565693954947fdc4bfa25eee))

## [2.2.0](https://github.com/dryvist/homelab-contracts/compare/v2.1.0...v2.2.0) (2026-07-13)


### Features

* migrate inventory resolution to OpenBao and RustFS ([#38](https://github.com/dryvist/homelab-contracts/issues/38)) ([285f428](https://github.com/dryvist/homelab-contracts/commit/285f428a30c39edcbba513165389bac43bb2b92f))

## [2.1.0](https://github.com/dryvist/homelab-contracts/compare/v2.0.0...v2.1.0) (2026-07-10)


### Features

* accept DHCP-first container fields (mac, reserved_ip, FQDN ip) ([#7](https://github.com/dryvist/homelab-contracts/issues/7)) ([cc1b7a0](https://github.com/dryvist/homelab-contracts/commit/cc1b7a02dad07545d8308198aa55649db2b7697f))
* add review-thread-resolver caller for instant bot-thread resolution ([#20](https://github.com/dryvist/homelab-contracts/issues/20)) ([b686a9b](https://github.com/dryvist/homelab-contracts/commit/b686a9bfc98f1fb7a9e0b18ec2cb836d0bcbe515))
* flow-lock global lease tooling + shared inventory_resolve role ([#19](https://github.com/dryvist/homelab-contracts/issues/19)) ([132758f](https://github.com/dryvist/homelab-contracts/commit/132758f9c069b1ab41adbec2ce362597085477a5))
* initial schema for ansible_inventory.json v1.0.0 ([#1](https://github.com/dryvist/homelab-contracts/issues/1)) ([8063581](https://github.com/dryvist/homelab-contracts/commit/8063581a7fc6503a23203e7850c2d615f4db18eb))
* **schemas:** reconcile ansible-inventory v2 and add nautobot-export-v1 ([096ee54](https://github.com/dryvist/homelab-contracts/commit/096ee54151e0df774a71cb91e80bdf79839e130f))


### Bug Fixes

* **renovate:** drop stale shadowed renovate.json5 ([#15](https://github.com/dryvist/homelab-contracts/issues/15)) ([0fcf006](https://github.com/dryvist/homelab-contracts/commit/0fcf006de92519cda184c7ece41d371837b96d2d))
* **schemas:** resync service-ports.yaml with terraform-proxmox constants ([#17](https://github.com/dryvist/homelab-contracts/issues/17)) ([96273d8](https://github.com/dryvist/homelab-contracts/commit/96273d83cf350ae51d0091e79172a1c0062e0ec0))

## [1.10.0](https://github.com/dryvist/homelab-contracts/compare/v1.9.0...v1.10.0) (2026-07-04)


### Features

* flow-lock global lease tooling + shared inventory_resolve role ([#19](https://github.com/dryvist/homelab-contracts/issues/19)) ([132758f](https://github.com/dryvist/homelab-contracts/commit/132758f9c069b1ab41adbec2ce362597085477a5))

## [1.9.0](https://github.com/dryvist/homelab-contracts/compare/v1.8.2...v1.9.0) (2026-07-03)


### Features

* add review-thread-resolver caller for instant bot-thread resolution ([#20](https://github.com/dryvist/homelab-contracts/issues/20)) ([b686a9b](https://github.com/dryvist/homelab-contracts/commit/b686a9bfc98f1fb7a9e0b18ec2cb836d0bcbe515))

## [1.8.2](https://github.com/dryvist/homelab-schemas/compare/v1.8.1...v1.8.2) (2026-07-02)


### Bug Fixes

* **schemas:** resync service-ports.yaml with terraform-proxmox constants ([#17](https://github.com/dryvist/homelab-schemas/issues/17)) ([96273d8](https://github.com/dryvist/homelab-schemas/commit/96273d83cf350ae51d0091e79172a1c0062e0ec0))

## [1.8.1](https://github.com/dryvist/homelab-schemas/compare/v1.8.0...v1.8.1) (2026-06-29)


### Bug Fixes

* **renovate:** drop stale shadowed renovate.json5 ([#15](https://github.com/dryvist/homelab-schemas/issues/15)) ([0fcf006](https://github.com/dryvist/homelab-schemas/commit/0fcf006de92519cda184c7ece41d371837b96d2d))

## [1.8.0](https://github.com/dryvist/homelab-schemas/compare/v1.7.0...v1.8.0) (2026-06-14)


### Features

* accept DHCP-first container fields (mac, reserved_ip, FQDN ip) ([#7](https://github.com/dryvist/homelab-schemas/issues/7)) ([cc1b7a0](https://github.com/dryvist/homelab-schemas/commit/cc1b7a02dad07545d8308198aa55649db2b7697f))
* initial schema for ansible_inventory.json v1.0.0 ([#1](https://github.com/dryvist/homelab-schemas/issues/1)) ([8063581](https://github.com/dryvist/homelab-schemas/commit/8063581a7fc6503a23203e7850c2d615f4db18eb))

## [1.7.0](https://github.com/dryvist/homelab-schemas/compare/v1.6.0...v1.7.0) (2026-06-12)


### Features

* accept DHCP-first container fields (mac, reserved_ip, FQDN ip) ([#7](https://github.com/dryvist/homelab-schemas/issues/7)) ([cc1b7a0](https://github.com/dryvist/homelab-schemas/commit/cc1b7a02dad07545d8308198aa55649db2b7697f))
* initial schema for ansible_inventory.json v1.0.0 ([#1](https://github.com/dryvist/homelab-schemas/issues/1)) ([8063581](https://github.com/dryvist/homelab-schemas/commit/8063581a7fc6503a23203e7850c2d615f4db18eb))

## [1.6.0](https://github.com/dryvist/homelab-schemas/compare/v1.5.0...v1.6.0) (2026-06-12)


### Features

* accept DHCP-first container fields (mac, reserved_ip, FQDN ip) ([#7](https://github.com/dryvist/homelab-schemas/issues/7)) ([cc1b7a0](https://github.com/dryvist/homelab-schemas/commit/cc1b7a02dad07545d8308198aa55649db2b7697f))
* initial schema for ansible_inventory.json v1.0.0 ([#1](https://github.com/dryvist/homelab-schemas/issues/1)) ([8063581](https://github.com/dryvist/homelab-schemas/commit/8063581a7fc6503a23203e7850c2d615f4db18eb))

## [1.5.0](https://github.com/dryvist/homelab-schemas/compare/v1.4.0...v1.5.0) (2026-06-12)


### Features

* accept DHCP-first container fields (mac, reserved_ip, FQDN ip) ([#7](https://github.com/dryvist/homelab-schemas/issues/7)) ([cc1b7a0](https://github.com/dryvist/homelab-schemas/commit/cc1b7a02dad07545d8308198aa55649db2b7697f))
* initial schema for ansible_inventory.json v1.0.0 ([#1](https://github.com/dryvist/homelab-schemas/issues/1)) ([8063581](https://github.com/dryvist/homelab-schemas/commit/8063581a7fc6503a23203e7850c2d615f4db18eb))

## [1.4.0](https://github.com/dryvist/homelab-schemas/compare/v1.3.0...v1.4.0) (2026-06-12)


### Features

* accept DHCP-first container fields (mac, reserved_ip, FQDN ip) ([#7](https://github.com/dryvist/homelab-schemas/issues/7)) ([cc1b7a0](https://github.com/dryvist/homelab-schemas/commit/cc1b7a02dad07545d8308198aa55649db2b7697f))
* initial schema for ansible_inventory.json v1.0.0 ([#1](https://github.com/dryvist/homelab-schemas/issues/1)) ([8063581](https://github.com/dryvist/homelab-schemas/commit/8063581a7fc6503a23203e7850c2d615f4db18eb))

## [1.3.0](https://github.com/dryvist/homelab-schemas/compare/v1.2.0...v1.3.0) (2026-06-09)


### Features

* initial schema for ansible_inventory.json v1.0.0 ([#1](https://github.com/dryvist/homelab-schemas/issues/1)) ([8063581](https://github.com/dryvist/homelab-schemas/commit/8063581a7fc6503a23203e7850c2d615f4db18eb))

## [1.2.0](https://github.com/dryvist/homelab-schemas/compare/v1.1.0...v1.2.0) (2026-06-09)


### Features

* initial schema for ansible_inventory.json v1.0.0 ([#1](https://github.com/dryvist/homelab-schemas/issues/1)) ([8063581](https://github.com/dryvist/homelab-schemas/commit/8063581a7fc6503a23203e7850c2d615f4db18eb))

## [1.1.0](https://github.com/dryvist/homelab-schemas/compare/v1.0.0...v1.1.0) (2026-06-07)


### Features

* initial schema for ansible_inventory.json v1.0.0 ([#1](https://github.com/dryvist/homelab-schemas/issues/1)) ([8063581](https://github.com/dryvist/homelab-schemas/commit/8063581a7fc6503a23203e7850c2d615f4db18eb))

## [Unreleased]

### Added

- Initial v1.0.0 JSON Schema for `ansible_inventory.json`
- Initial `service-ports.yaml` constants (extracted from `JacobPEvans/terraform-proxmox/locals.tf:pipeline_constants`)
- Reference example `examples/ansible_inventory.json`
- One-line `tests/validate.sh` invoking `check-jsonschema`
- CI workflow with semver-bump validation
- ADRs covering rationale, format choice, and versioning policy
- Mermaid diagrams: ecosystem-context, schema-versioning, consumers
