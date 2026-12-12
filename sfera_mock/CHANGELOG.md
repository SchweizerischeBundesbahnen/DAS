# Changelog

## [0.24.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.23.1...sfera_mock-v0.24.0) (2026-12-12)


### Features

* add feature flag TRAIN_SERIES_N_AVAILABLE ([#2908](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2908)) ([#3247](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3247)) ([b62a634](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b62a6343ba887fe1e5ea111f8dc12a9e3c8ee7c2))
* ignore brakeSeries from last station / bracket station ([#2907](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2907)) ([#3241](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3241)) ([b88b81e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b88b81ea316b9c4c022ff68c8f348cf3c9db9d67))

## [0.23.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.23.0...sfera_mock-v0.23.1) (2026-11-24)


### Bug Fixes

* standardise backend logging as ECS JSON for Splunk ([#2651](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2651)) ([#3139](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3139)) ([6a17704](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6a17704bc665948ebeb920fa826932cebb535e53))

## [0.23.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.22.0...sfera_mock-v0.23.0) (2026-11-02)


### Features

* request initial related train information ([#2593](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2593)) ([#2931](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2931)) ([aba7170](https://github.com/SchweizerischeBundesbahnen/DAS/commit/aba7170a1e4de7595950b13d62b29050ead0c047))


### Bug Fixes

* unescape after parsing nested xml  ([#3062](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3062)) ([4d1f2a2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4d1f2a28abbcdd054a31a0cbb29c9ee3d2d5dbba))


### Dependencies

* **sfera-mock:** update dependency org.springframework.boot:spring-boot-starter-parent to v4.1.2 ([#3033](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3033)) ([a72f6e3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a72f6e388398c0b94a8e92ab940b14e94a16e4f1))

## [0.22.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.21.0...sfera_mock-v0.22.0) (2026-10-14)


### Features

* handle journey updates and overrides correctly ([#2940](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2940)) ([#2961](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2961)) ([cd23f67](https://github.com/SchweizerischeBundesbahnen/DAS/commit/cd23f67c4c0e0255a0e3a39679064a43f8709b53))
* implement switchback ([#2227](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2227)) ([#2955](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2955)) ([4723fb9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4723fb94a0439df9936033df5afcf83fbcf19e4f))
* repeated line foot notes are collapsed on second appearance ([#2219](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2219)) ([#2917](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2917)) ([ee926cf](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ee926cf1851e11748d543ccfb176ad7dd0f47a58))

## [0.21.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.20.0...sfera_mock-v0.21.0) (2026-10-02)


### Features

* build local regulation SPs and NSPs ([#1648](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1648)) ([#2798](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2798)) ([908c112](https://github.com/SchweizerischeBundesbahnen/DAS/commit/908c112ab5f19d70dd8f16729d13bed454e9b64e))
* mock static related train information ([#2793](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2793)) ([#2848](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2848)) ([7183432](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7183432b66cff9f2d8d59f3976c6773f08e318cb))


### Bug Fixes

* load local regulation from file system ([#2847](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2847)) ([8ec2370](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8ec23709e02b75365cb97143a89701dc9cd95bd6))

## [0.20.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.19.0...sfera_mock-v0.20.0) (2026-09-15)


### Features

* fixed point relevance indicator ([#1201](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1201)) ([#2617](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2617)) ([08c47b5](https://github.com/SchweizerischeBundesbahnen/DAS/commit/08c47b5a9faedafae87fcb390e5aff69ebefad5a))
* timed advancement works without sfera delay ([#2491](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2491)) ([#2614](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2614)) ([7aa43c7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7aa43c7d06777a801bdd3f1b5d0cdd39e0aa31fc))
* update reduced journey overview ([#243](https://github.com/SchweizerischeBundesbahnen/DAS/issues/243)) ([#2791](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2791)) ([14e02d6](https://github.com/SchweizerischeBundesbahnen/DAS/commit/14e02d6f841e703cbebb0c5b6a66563b82aa1b50))


### Documentation

* create testdata for manual tests ([#2628](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2628)) ([6c64a01](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6c64a01decf9c7243d54dc663280a133fc4bb705))
* create testdata for manual tests MAN1 ([#2701](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2701)) ([3479b28](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3479b289b45c1ea09e58ae11ed135b91d9ec6881))
* create testdata for manual tests MAN2 ([#2643](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2643)) ([a2d8dda](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a2d8dda6b9c85fa47dfbeef0a388f6207cafba1d))
* create testdata for manual tests MAN3 ([#2663](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2663)) ([545f153](https://github.com/SchweizerischeBundesbahnen/DAS/commit/545f1531576823c03acb401b15b46ae108a366e4))
* testdata for 2145 ([#2790](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2790)) ([5c2f1c9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5c2f1c9251f306532d9f5762158257a64ab44bc7))

## [0.19.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.18.2...sfera_mock-v0.19.0) (2026-08-10)


### Features

* add animation to notifications ([#1880](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1880)) ([#2552](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2552)) ([8b77645](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8b7764500ec2150493aca1dd816995b3630cb8e0))
* add planned time deviation display ([#2257](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2257)) ([#2539](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2539)) ([b16c0fc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b16c0fceffd65d03769512400019bbd3355ed54d))
* save full uic code and pass index from zis formations ([#1619](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1619)) ([#2557](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2557)) ([e3fa3b4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e3fa3b4720dcc3ffac1875415e10dc741530bc38))

## [0.18.2](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.18.1...sfera_mock-v0.18.2) (2026-07-23)


### Bug Fixes

* sfera mock uses openbao vault ([#1547](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1547)) ([c6b77d8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c6b77d8fcb75a94aed9bd61bd4d8d0d1c51e41c6))

## [0.18.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.18.0...sfera_mock-v0.18.1) (2026-07-20)


### Bug Fixes

* sfera-mock formation insert.sql column rename ([#2443](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2443)) ([22e4a3f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/22e4a3ffb4fa98a10cc15e6f970ac837d6e038e4))

## [0.18.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.17.0...sfera_mock-v0.18.0) (2026-07-09)


### Features

* add customer oriented departure ([#148](https://github.com/SchweizerischeBundesbahnen/DAS/issues/148)) ([#2108](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2108)) ([f01d747](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f01d7477d4851b425000fb1f391a499878bb8a5a))
* add ECTS and track end signals ([#1628](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1628)) ([#1484](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1484)) ([#2323](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2323)) ([dac3e20](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dac3e20311fc0ef0ef2c33107e0f7cc17eba4a4e))
* add planned release time as departure time on stopping points ([#1339](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1339)) ([#2325](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2325)) ([b7b2496](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b7b2496d8010b1ff2c595f798174866b3a4c420b))
* implemened timed advancement for specific routes ([#1419](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1419)) ([#2374](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2374)) ([8ebbc79](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8ebbc79d5feae1856ff4a441f6f43f1e0c28bbcd))
* use RADN Service Point name ([#2225](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2225))  ([#2376](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2376)) ([7530cea](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7530cea9901d46d3f5db3ed3da245d509e8f052c))


### Bug Fixes

* add identifier to balise and levelcrossing ([#2109](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2109)) ([#2349](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2349)) ([1a33986](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1a33986e6364582d86da0bd339c014794d8884f6))
* adjusted footnotes ordering to always be after service point ([#2373](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2373)) ([c175b35](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c175b3534430b188861744fadeee27ea281d8d9c))


### Documentation

* add more break sheet variations ([#2294](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2294)) ([310518f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/310518fe87fefa0b30907e203f5eb66a424a008d))
* add sim footnotes ([#2202](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2202)) ([8e7cc35](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8e7cc3508fd68b2664bc608ee40b5318b32a0d16))

## [0.17.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.16.0...sfera_mock-v0.17.0) (2026-05-29)


### Features

* implemented color priority for journey table ([#1125](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1125)) ([#2150](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2150)) ([935cc44](https://github.com/SchweizerischeBundesbahnen/DAS/commit/935cc44990a18a1e60144e5bba3f97244aa0794f))

## [0.16.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.15.0...sfera_mock-v0.16.0) (2026-05-20)


### Features

* add option to hide station signals ([#811](https://github.com/SchweizerischeBundesbahnen/DAS/issues/811)) ([#2111](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2111)) ([1b0e8fd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1b0e8fda90d0b1e5bdb532d7377646d8fcf6494a))
* add support for invalid sp updates ([#1967](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1967)) ([#2106](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2106)) ([17f88ae](https://github.com/SchweizerischeBundesbahnen/DAS/commit/17f88ae9bf9115cf06c43332e7dd0c79feb9f32d))
* consolidate sequential additional speed restrictions ([#566](https://github.com/SchweizerischeBundesbahnen/DAS/issues/566)) ([#2123](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2123)) ([8fc9a2f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8fc9a2f171503ff1d7154d8c72c3edd54cfa6135))
* display all sim changes in foot notes ([#1126](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1126)) ([#2104](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2104)) ([4e7c4f3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4e7c4f3c1ab07a6d01be29597871105828721350))


### Bug Fixes

* prioritize km nsp for signal and service point ([#1863](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1863)) ([#2081](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2081)) ([2fd1f50](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2fd1f5042c8f8998aa70a00f04f1ff3bf7045691))


### Documentation

* lightweight usertests improve testdata ([#2124](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2124)) ([649f739](https://github.com/SchweizerischeBundesbahnen/DAS/commit/649f739deeeb18c02b200911dbc705e515a1f848))

## [0.15.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.14.0...sfera_mock-v0.15.0) (2026-05-04)


### Features

* add departure process checklist dialog and warning ([#627](https://github.com/SchweizerischeBundesbahnen/DAS/issues/627)) ([#1978](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1978)) ([30af84e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/30af84eaef7d8c46d116dfef691754cf4ceb5c3b))
* add suspicious segment profiles ([#409](https://github.com/SchweizerischeBundesbahnen/DAS/issues/409)) ([#1960](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1960)) ([ab39558](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ab395588ac13c3713af50e8e6fe0cdf8e27d9fac))
* client checks valid app versions ([#1407](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1407)) ([#2053](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2053)) ([e0eae7b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e0eae7b85652592dbf2d86b4df82303a3deef226))


### Bug Fixes

* show checklist button only when service point is stop ([#627](https://github.com/SchweizerischeBundesbahnen/DAS/issues/627)) ([#2017](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2017)) ([5961115](https://github.com/SchweizerischeBundesbahnen/DAS/commit/596111585c2e094cc71cb222254e410e0cdc74b4))
* suspicious segment profiles are displayed in between adjacent service points ([#409](https://github.com/SchweizerischeBundesbahnen/DAS/issues/409)) ([#2039](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2039)) ([111d6e8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/111d6e8d9161fcf5504377250b5da7efd15a58d6))
* update backend and mock to SFERA v4 ([#2000](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2000)) ([#2057](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2057)) ([fc89e30](https://github.com/SchweizerischeBundesbahnen/DAS/commit/fc89e302a2bc68114d8ef4342d062f4d95fae00f))


### Documentation

* lightweight usertest testdata jp fixes ([#2043](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2043)) ([a12e8aa](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a12e8aae704addc60cf3d8c7c55e8fa479c8e163))
* lightweight usertests testdata ([#2021](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2021)) ([c5d1eab](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c5d1eab6641d1fc1d154fc30fb8b74f7edee882c))
* lightweight usertests testdata fixes ([#2041](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2041)) ([d19a2a9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d19a2a90dbf39fe980460169f3cbdb5dac106bb2))

## [0.14.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.13.0...sfera_mock-v0.14.0) (2026-03-23)


### Features

* add links to tour system ([#96](https://github.com/SchweizerischeBundesbahnen/DAS/issues/96)) ([#1930](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1930)) ([f7edd9a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f7edd9a30403636a99a1a68e0dde1308f3ff2bc8))
* add locking out signals ([#453](https://github.com/SchweizerischeBundesbahnen/DAS/issues/453)) ([#1894](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1894)) ([3a35379](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3a353798b3da70884799c6b9a2e4d2823a6dea6c))
* advised speed is max line speed ([#1327](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1327)) ([#1896](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1896)) ([360a602](https://github.com/SchweizerischeBundesbahnen/DAS/commit/360a6022f6bc677c80052c2478bd7cbe31d41c83))

## [0.13.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.12.0...sfera_mock-v0.13.0) (2026-03-10)


### Features

* add advised speed hints ([#973](https://github.com/SchweizerischeBundesbahnen/DAS/issues/973)) ([#1797](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1797)) ([1a3cff1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1a3cff119f41a6a49b5b4e0a9461a0d62ec973cc))
* radio channel change on entry signal ([#1237](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1237)) ([#1881](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1881)) ([5539278](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5539278aa3ee60a72f44387de3445dd6aa9446ac))


### Bug Fixes

* updated available evu ([#1847](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1847)) ([#1862](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1862)) ([167bc8b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/167bc8b651b7839296f3dd65437d02753419c243))


### Documentation

* update operating days ([#1889](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1889)) ([0f2795c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/0f2795cda61f272e4b5a01bac38cdb931d58f257))

## [0.12.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.11.0...sfera_mock-v0.12.0) (2026-02-24)


### Features

* add short term changes ([#99](https://github.com/SchweizerischeBundesbahnen/DAS/issues/99)) ([#1735](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1735)) ([5c6c09c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5c6c09ce4727fc5a71914d93a26771f8bef8a535))
* handle and display errors from SFERA ([#652](https://github.com/SchweizerischeBundesbahnen/DAS/issues/652)) ([#1632](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1632)) ([6a4a631](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6a4a631b17001f14e3554fb5dc20effeeefae797))
* ignore TC updates after journey loaded ([#1416](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1416)) ([#1780](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1780)) ([98298b9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/98298b9b3187093db2ffc68f2dad70af43596214))
* implement preloal from S3 Bucket ([#928](https://github.com/SchweizerischeBundesbahnen/DAS/issues/928)) ([#1723](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1723)) ([dbb9d63](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dbb9d630599eb32c46efe40455b63589e8bcb1a4))
* increase size of asterisk for dispatcher auth ([#1588](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1588)) ([#1680](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1680)) ([ec2c016](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ec2c016c22ebe58187e4892726b32bb41aa02471))
* prioritize notifications displaying maximum two ([#1402](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1402)) ([#1785](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1785)) ([8b2ecab](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8b2ecab4ad5861e62327efab34dbe238f4c665b2))
* show hidden stops ([#1542](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1542)) ([#1775](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1775)) ([0b02f48](https://github.com/SchweizerischeBundesbahnen/DAS/commit/0b02f48acd4ccfbf31ac1230b66c44b0e313cbe8))
* visualize changes (update & deletes) of journey table ([#241](https://github.com/SchweizerischeBundesbahnen/DAS/issues/241)) ([#1695](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1695)) ([53b668a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/53b668adbf155406c22658255cbeedc9c4af06d1))


### Bug Fixes

* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.5.10 ([#1664](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1664)) ([7fb3bc0](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7fb3bc005cfd32fead20400c241fe7b8db6bd9e7))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.5.9 ([#1578](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1578)) ([6deaa39](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6deaa39d2868f3140310c175eb2977e2bf87ac0e))
* fix formation test data ([#1771](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1771)) ([14d9e9c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/14d9e9cf1d9bb120f1c72bcc6b0e5541065afd6e))
* ordered formation runs ([#1794](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1794)) ([5c9e448](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5c9e448b12608e5277fb025df2818b2f8201cd34))


### Documentation

* 2266 fix departure and footnote ([#1589](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1589)) ([83b623a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/83b623a0739009e16c0b058d46cb94ecc3abfaaf))
* ux test 1671 static operational day ([#1639](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1639)) ([d154f06](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d154f068ac9fb0bbcfa48843f316d6af6963d79a))
* ux testdata 2026 02 ([#1631](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1631)) ([34c2dd8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/34c2dd82df9719c6c2b69bcdf04deafd7a6418e5))
* ux testdata 2026 02 fixes ([#1655](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1655)) ([eabbaca](https://github.com/SchweizerischeBundesbahnen/DAS/commit/eabbaca83a08e0a9d4e064b219e3aa0a26b308b4))
* ux testdata 2026 02 fixes part 2 ([#1662](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1662)) ([e5fd4f4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e5fd4f4d7eb4564c6489b691902864d1a8c05f1d))
* ux testdata remove puea ([#1725](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1725)) ([c113802](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c1138027fb3a596409efd58efd72eec232ed382d))

## [0.11.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.10.0...sfera_mock-v0.11.0) (2026-01-09)


### Features

* add brake- and loadslip ([#692](https://github.com/SchweizerischeBundesbahnen/DAS/issues/692)) ([#1506](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1506)) ([19ee997](https://github.com/SchweizerischeBundesbahnen/DAS/commit/19ee997dad58e2f1cc6bca12736ed05c4a2e2f55))
* add power grid overload notification ([#244](https://github.com/SchweizerischeBundesbahnen/DAS/issues/244)) ([#1556](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1556)) ([db1c2a2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/db1c2a2a6f9a738215d1c7522d0771eb5a11aab0))
* added departure dispatch notification ([#124](https://github.com/SchweizerischeBundesbahnen/DAS/issues/124)) ([#1551](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1551)) ([74682a4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/74682a4eefce92584a46560c5e290a3f86f1878d))
* summarize graded curve speeds ([#584](https://github.com/SchweizerischeBundesbahnen/DAS/issues/584)) ([#1489](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1489)) ([c3aa807](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c3aa8073852ee7ca713fb1f930b8fd800120457b))
* zis formation triggers for ux tests ([#1445](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1445)) ([#1550](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1550)) ([381aa16](https://github.com/SchweizerischeBundesbahnen/DAS/commit/381aa1620ab5685bc759b1fcdfac0419d67d8c7e))


### Bug Fixes

* only show network change when type changes ([#1585](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1585)) ([40fcff6](https://github.com/SchweizerischeBundesbahnen/DAS/commit/40fcff6ec1d07a405bdb0f05e73d91923438e2c8))


### Documentation

* add T9999 operating day ([#1543](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1543)) ([ca9d795](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ca9d79596fc298bee377b2d671ae9063986e52e6))
* testdata minor fixes ([#1558](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1558)) ([6a89cb1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6a89cb13a442e93a6438c6b08eb3431b05682754))

## [0.10.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.9.0...sfera_mock-v0.10.0) (2025-12-02)


### Features

* add departure authorization ([#226](https://github.com/SchweizerischeBundesbahnen/DAS/issues/226)) ([#1439](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1439)) ([25a36ad](https://github.com/SchweizerischeBundesbahnen/DAS/commit/25a36ad8a228e9465041672c47a4eac1b79ab5ab))
* add DIST to advised speeds ([#1401](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1401)) ([#1426](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1426)) ([ee5f02b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ee5f02b79a05c14e21fe5c74f1e943d6b83b79a5))
* add track group to service point ([#1072](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1072)) ([#1421](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1421)) ([00d1897](https://github.com/SchweizerischeBundesbahnen/DAS/commit/00d18973c23994cff7ae1ba727651bb87c5f93dd))
* advised speeds over multiple segment profiles ([#1285](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1285)) ([#1364](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1364)) ([61a9be2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/61a9be2675dfbe6e6cc528b0e6372b692742d2de))
* implement no replacement series available notification ([#938](https://github.com/SchweizerischeBundesbahnen/DAS/issues/938)) ([#1368](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1368)) ([c6338c1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c6338c10f68b50bccd23ec372b489f6aa3f87b1f))
* unknown advised speeds are displayed to signals ([#1306](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1306)) ([#1427](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1427)) ([8063e95](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8063e951a86eaec2a956ad306c04862636f1011a))


### Bug Fixes

* communication network changes display ([#1404](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1404)) ([61d18d9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/61d18d95886b4e65fe26f2c6f9f16bf21038b7b6))
* conjunct advised speed will not signal END but only play start sound ([#1364](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1364)) ([61a9be2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/61a9be2675dfbe6e6cc528b0e6372b692742d2de))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.5.7 ([#1396](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1396)) ([d143f27](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d143f274cd571188826f6e80cd3f88a15f18e0f2))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.5.8 ([#1464](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1464)) ([a63429b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a63429ba3e2d9c637b6bfe5aee1925d118555205))
* refactor line- and calculated speed ([#1317](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1317)) ([#1382](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1382)) ([1907f30](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1907f302f67065fff01b5d1e1ffa89f349fb7af0))
* sfera v3 ([#1391](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1391)) ([e612808](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e6128083360ab330ce734b46f9aabf83b8bc488f))


### Documentation

* 2266 add vpro to liestal ([#1425](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1425)) ([e629e12](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e629e12d3e452b98f619677b539a2c687a54698b))
* add vpro to all servicepoints and fix time ([#1410](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1410)) ([4a3577f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4a3577f30219323e9e21378cd3295a9e3c8cff85))
* fix calculated speed location of Sissach in 2266 ([#1317](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1317)) ([#1380](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1380)) ([2611fce](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2611fce85f534bb7b947a65b84e8f4c212551d2c))
* fix track group and date ([#1486](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1486)) ([5d582e3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5d582e3e2ea15cb82ea4f358988d85978b092b3c))
* fix version for time and vpro ([#1415](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1415)) ([d06239b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d06239bfb1a38b0014c02539329ee1270b2fc65e))

## [0.9.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.8.0...sfera_mock-v0.9.0) (2025-10-21)


### Features

* add additional service points ([#258](https://github.com/SchweizerischeBundesbahnen/DAS/issues/258)) ([#1295](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1295)) ([e5bc6f1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e5bc6f12f5219b8d54ffe7a823e50bc1a080c178))
* add betweenBrackets to service points ([#600](https://github.com/SchweizerischeBundesbahnen/DAS/issues/600)) ([#1279](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1279)) ([602e934](https://github.com/SchweizerischeBundesbahnen/DAS/commit/602e934a56766070afcac93a4cb008a04d0879b8))
* add replacement series notification ([#507](https://github.com/SchweizerischeBundesbahnen/DAS/issues/507)) ([#1324](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1324)) ([49aa770](https://github.com/SchweizerischeBundesbahnen/DAS/commit/49aa7702821e6da4c554bc6180f250ba2730fea5))
* handle elements before first service point ([#498](https://github.com/SchweizerischeBundesbahnen/DAS/issues/498)) ([#1297](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1297)) ([a9a85e9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a9a85e913ddec25c351d1d1d74e7780c11a901b0))
* ignore whitespaces in speeds from TMS VAD [#1243](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1243) ([#1304](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1304)) ([817bf64](https://github.com/SchweizerischeBundesbahnen/DAS/commit/817bf642c5e93684cd416cf99db2ad59fb75bd47))
* journeys with shunting movement ([#264](https://github.com/SchweizerischeBundesbahnen/DAS/issues/264)) ([#1346](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1346)) ([246bc09](https://github.com/SchweizerischeBundesbahnen/DAS/commit/246bc092163d021d8151ddf438fb5f20cbd9184f))
* preload mqtt connection and sfera xml ([#914](https://github.com/SchweizerischeBundesbahnen/DAS/issues/914)) ([#1265](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1265)) ([4e5d5fe](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4e5d5fefbf97e69928d4fccdaa4e99dda59ae0b7))


### Bug Fixes

* **deps:** update dependency com.solace.spring.cloud:solace-spring-cloud-bom to v4.11.0 ([#1334](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1334)) ([b61ada4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b61ada461d9889f5912cfef198bbb07ff60e50a6))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.5.6 ([#1277](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1277)) ([38332dc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/38332dc3320357c265eac32a2fb0dabe2c1a9b5c))
* fix journey update in 2266 ([#1269](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1269)) ([4fd3b08](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4fd3b0882d737c773b1c1728484b2444cc54e329))
* support standalone mode correctly ([#1299](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1299)) ([679030b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/679030b3199909ed4b027bc0794249220336559c))
* various adjustments to chevron positioning ([#1238](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1238)) ([#1338](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1338)) ([e86dbb8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e86dbb8b10f0d5a282eb31ce9b5c5039a9e0b18f))


### Documentation

* add events and change puea ([#1260](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1260)) ([9ea9a2c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9ea9a2c0688fe13ba2ee3fa53a73262215258a6e))
* add testdata 2029 ([#1286](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1286)) ([b8f0e37](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b8f0e37b39de19302f6b1eeea9357079628845e5))
* fix event 1672 ([#1262](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1262)) ([8c6eb42](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8c6eb422e4a33e92716d6f40298bff3693dd590d))

## [0.9.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.8.0...sfera_mock-v0.9.0) (2025-10-20)


### Features

* add additional service points ([#258](https://github.com/SchweizerischeBundesbahnen/DAS/issues/258)) ([#1295](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1295)) ([e5bc6f1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e5bc6f12f5219b8d54ffe7a823e50bc1a080c178))
* add betweenBrackets to service points ([#600](https://github.com/SchweizerischeBundesbahnen/DAS/issues/600)) ([#1279](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1279)) ([602e934](https://github.com/SchweizerischeBundesbahnen/DAS/commit/602e934a56766070afcac93a4cb008a04d0879b8))
* add replacement series notification ([#507](https://github.com/SchweizerischeBundesbahnen/DAS/issues/507)) ([#1324](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1324)) ([49aa770](https://github.com/SchweizerischeBundesbahnen/DAS/commit/49aa7702821e6da4c554bc6180f250ba2730fea5))
* handle elements before first service point ([#498](https://github.com/SchweizerischeBundesbahnen/DAS/issues/498)) ([#1297](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1297)) ([a9a85e9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a9a85e913ddec25c351d1d1d74e7780c11a901b0))
* ignore whitespaces in speeds from TMS VAD [#1243](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1243) ([#1304](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1304)) ([817bf64](https://github.com/SchweizerischeBundesbahnen/DAS/commit/817bf642c5e93684cd416cf99db2ad59fb75bd47))
* journeys with shunting movement ([#264](https://github.com/SchweizerischeBundesbahnen/DAS/issues/264)) ([#1346](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1346)) ([246bc09](https://github.com/SchweizerischeBundesbahnen/DAS/commit/246bc092163d021d8151ddf438fb5f20cbd9184f))
* preload mqtt connection and sfera xml ([#914](https://github.com/SchweizerischeBundesbahnen/DAS/issues/914)) ([#1265](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1265)) ([4e5d5fe](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4e5d5fefbf97e69928d4fccdaa4e99dda59ae0b7))


### Bug Fixes

* **deps:** update dependency com.solace.spring.cloud:solace-spring-cloud-bom to v4.11.0 ([#1334](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1334)) ([b61ada4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b61ada461d9889f5912cfef198bbb07ff60e50a6))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.5.6 ([#1277](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1277)) ([38332dc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/38332dc3320357c265eac32a2fb0dabe2c1a9b5c))
* fix journey update in 2266 ([#1269](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1269)) ([4fd3b08](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4fd3b0882d737c773b1c1728484b2444cc54e329))
* support standalone mode correctly ([#1299](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1299)) ([679030b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/679030b3199909ed4b027bc0794249220336559c))
* various adjustments to chevron positioning ([#1238](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1238)) ([#1338](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1338)) ([e86dbb8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e86dbb8b10f0d5a282eb31ce9b5c5039a9e0b18f))


### Documentation

* add events and change puea ([#1260](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1260)) ([9ea9a2c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9ea9a2c0688fe13ba2ee3fa53a73262215258a6e))
* add testdata 2029 ([#1286](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1286)) ([b8f0e37](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b8f0e37b39de19302f6b1eeea9357079628845e5))
* fix event 1672 ([#1262](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1262)) ([8c6eb42](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8c6eb422e4a33e92716d6f40298bff3693dd590d))

## [0.8.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.7.0...sfera_mock-v0.8.0) (2025-09-18)


### Features

* currentPosition and next stop are time dependent ([#766](https://github.com/SchweizerischeBundesbahnen/DAS/issues/766)) ([#1169](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1169)) ([cdf56f8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/cdf56f8b063f978fe2db9f8f6ccf184b76fa46d6))
* dynamic timestamps in JP updates ([#1213](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1213)) ([#1214](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1214)) ([ddc7f7a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ddc7f7a5b1f58916b1c808630dbed93fe0f26d82))


### Bug Fixes

* asr parsing from journey profile ([#1054](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1054)) ([#1220](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1220)) ([b70b319](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b70b3193e86a1aa961646f4565d8db84e5802f27))
* **deps:** update dependency com.solace.spring.cloud:solace-spring-cloud-bom to v4.10.0 ([#1229](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1229)) ([4dbf99a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4dbf99a6973f026c828864c90917db294d29eee7))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.5.5 ([#1190](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1190)) ([e56d468](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e56d468ed336f76480376adfa9561589930be05e))
* **deps:** update dependency org.springframework.cloud:spring-cloud-dependencies to v2025 ([#1234](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1234)) ([4c0542a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4c0542a199aae71729550f9c7e920785abed365f))
* next manual event to include all event payload ([#1224](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1224)) ([ca8005f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ca8005fac8f75aed748fb13ea8434d935c9853c5))
* used T25 for local regulation test journey as T24 was already used ([#1198](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1198)) ([2732a82](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2732a828536f9d0a149028ca6b6a28c112db2635))


### Documentation

* change ux testdata ([#1212](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1212)) ([2cf6b13](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2cf6b1358d608024575000a0e75ae322a594ac62))
* change ux testdata ([#1248](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1248)) ([37a3822](https://github.com/SchweizerischeBundesbahnen/DAS/commit/37a3822e9f4fd5380fe5d9d2358a464acd862776))
* fix 1672 ([#1232](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1232)) ([498c88f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/498c88fe5ae454391710a145d0cc2a10765bfc10))
* fix 1672 jp update ([#1252](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1252)) ([dab4336](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dab4336910c8acb9774e525f7aefc0c47a6d9fc5))
* minor fixes testdata ([#1246](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1246)) ([cc1fecd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/cc1fecd966b29a56a88ab3ca3120c3d37dc5f2f4))

## [0.7.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.6.0...sfera_mock-v0.7.0) (2025-08-15)


### Features

* added automatic advancement on invisible signals ([#662](https://github.com/SchweizerischeBundesbahnen/DAS/issues/662)) ([#1153](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1153)) ([719967e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/719967e287a5edbd00238eb3aef1b025741cd069))
* append local regulations to segment profiles ([#1033](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1033)) ([#1137](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1137)) ([f12ad49](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f12ad491a966074997251882d9710cc4ed8c352e))


### Bug Fixes

* **deps:** update dependency com.solace.spring.cloud:solace-spring-cloud-bom to v4.8.1 ([#1155](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1155)) ([9eb8d86](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9eb8d865acbb5a9f36be4c1a2be73a17efe3c765))
* **mock:** 2266 is adapted for lightweight user testings ([#1150](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1150)) ([3f5e821](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3f5e82176284f25bddd79c75e56ea5829fc4173b))

## [0.6.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.5.1...sfera_mock-v0.6.0) (2025-08-06)


### Features

* add uncoded operational indication ([#126](https://github.com/SchweizerischeBundesbahnen/DAS/issues/126)) ([#1092](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1092)) ([add604d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/add604d4953118be4163507e986c328c9da43646))
* added ADL Message ([#228](https://github.com/SchweizerischeBundesbahnen/DAS/issues/228)) ([#1116](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1116)) ([5fd848d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5fd848d0a1eb6fbfc46f7639ebd098858ed1bc6b))
* departure times are underlined ([#259](https://github.com/SchweizerischeBundesbahnen/DAS/issues/259)) ([#1114](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1114)) ([736d247](https://github.com/SchweizerischeBundesbahnen/DAS/commit/736d2477ab11809d3c6320248ec6e76ebc1555a6))
* empty local speed can have blue indicator ([#891](https://github.com/SchweizerischeBundesbahnen/DAS/issues/891)) ([#1110](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1110)) ([4a14575](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4a14575c31d4a47e88c75d564c43e9356a0e618f))
* show sim corridor in modal sheet ([#940](https://github.com/SchweizerischeBundesbahnen/DAS/issues/940)) ([#1105](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1105)) ([40e5609](https://github.com/SchweizerischeBundesbahnen/DAS/commit/40e560917fd83851677d54b4cd890d4796a4b99d))


### Bug Fixes

* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.5.4 ([#1129](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1129)) ([34d2436](https://github.com/SchweizerischeBundesbahnen/DAS/commit/34d2436610c4166603c3ca2113a959e285ee80f2))

## [0.5.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.5.0...sfera_mock-v0.5.1) (2025-07-14)


### Bug Fixes

* release sfera-mock ([#1096](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1096)) ([4456943](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4456943c189914932a54554d04a772e0a3ab4362))

## [0.5.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.4.0...sfera_mock-v0.5.0) (2025-07-08)


### Features

* add calculated speed ([#88](https://github.com/SchweizerischeBundesbahnen/DAS/issues/88)) ([#1080](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1080)) ([913054f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/913054f03fab2e3633d0cef2fc516ded192641e7))
* added details modal for additional speed restrictions ([#567](https://github.com/SchweizerischeBundesbahnen/DAS/issues/567)) ([#892](https://github.com/SchweizerischeBundesbahnen/DAS/issues/892)) ([b5468b8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b5468b8c686d9456fdd8d55e0d44d7146aa6f75c))
* always display line speed in sticky header ([#932](https://github.com/SchweizerischeBundesbahnen/DAS/issues/932)) ([#1069](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1069)) ([539a16f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/539a16f1ec0434e6fe1e4348a37d621f92da3aa3))
* bahnhofseigenschaften  ([#127](https://github.com/SchweizerischeBundesbahnen/DAS/issues/127)) ([#1074](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1074)) ([66fe982](https://github.com/SchweizerischeBundesbahnen/DAS/commit/66fe982f4c325eab73b4413c4eb5f9b06f129928))
* client displays xx speeds ([#502](https://github.com/SchweizerischeBundesbahnen/DAS/issues/502)) ([#1038](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1038)) ([a7dab99](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a7dab9904bca4b36500b976a019872a53d290495))
* consolidate complex additional speed restrictions ([#227](https://github.com/SchweizerischeBundesbahnen/DAS/issues/227)) ([#984](https://github.com/SchweizerischeBundesbahnen/DAS/issues/984)) ([c68068b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c68068b64ff6fcaddec38019b2e67b0c1b5efcee))
* handle contactList over multiple SP ([#1004](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1004)) ([#1056](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1056)) ([242d35a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/242d35a25504e165cb38c89735b66365ce386777))
* handling of missing data in detail modal ([#1040](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1040)) ([#1053](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1053)) ([9651bbd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9651bbd86ae6596df1edfdd70352cf161296154e))
* implement graduated speed info ([#231](https://github.com/SchweizerischeBundesbahnen/DAS/issues/231)) ([#831](https://github.com/SchweizerischeBundesbahnen/DAS/issues/831)) ([bfab300](https://github.com/SchweizerischeBundesbahnen/DAS/commit/bfab30046b2ba4893f121016ad2fb896c63551d1))
* massgebende neigung ([#225](https://github.com/SchweizerischeBundesbahnen/DAS/issues/225)) ([#841](https://github.com/SchweizerischeBundesbahnen/DAS/issues/841)) ([4c27956](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4c2795631c8cec9493b69ea8b1d6918d3c84a987))
* only display AdditionalSpeedRestriction within journey time ([#911](https://github.com/SchweizerischeBundesbahnen/DAS/issues/911)) ([#966](https://github.com/SchweizerischeBundesbahnen/DAS/issues/966)) ([65e9318](https://github.com/SchweizerischeBundesbahnen/DAS/commit/65e9318f0b040d1f699a1e18e6e60c4a12bd47b6))
* planned and operational times ([#84](https://github.com/SchweizerischeBundesbahnen/DAS/issues/84)) ([#906](https://github.com/SchweizerischeBundesbahnen/DAS/issues/906)) ([54b53f3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/54b53f390f08df0edffd7c583fe920ef7ae9839d))
* search journey with modal in loaded journey ([#456](https://github.com/SchweizerischeBundesbahnen/DAS/issues/456)) ([#1051](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1051)) ([ff232f5](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ff232f574d2e073839ff553170cd21cdefc59eb6))
* warnfunktion geschlossenes signal ([#98](https://github.com/SchweizerischeBundesbahnen/DAS/issues/98)) ([#982](https://github.com/SchweizerischeBundesbahnen/DAS/issues/982)) ([7f6de3a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7f6de3af841ce1335fc5917080798907fb5329b5))


### Bug Fixes

* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.4.5 ([#845](https://github.com/SchweizerischeBundesbahnen/DAS/issues/845)) ([d65eb90](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d65eb901eee9670acef26d746652e3e482f9849d))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.5.0 ([#954](https://github.com/SchweizerischeBundesbahnen/DAS/issues/954)) ([86a515b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/86a515bb7c4f64bf7d233d0174cc36e7ee29efb1))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.5.3 ([#1059](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1059)) ([46bec4d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/46bec4dbc28f6d1561a50a6a233cf219e6894b51))


### Documentation

* 7318 add events ([#1071](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1071)) ([bbea346](https://github.com/SchweizerischeBundesbahnen/DAS/commit/bbea34623040af55c8e960e3e8c34a3e0a09ca61))
* add footnotes, graduatedSpeedInfo and contactInfo DE ([#929](https://github.com/SchweizerischeBundesbahnen/DAS/issues/929)) ([a78b28a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a78b28a4be8db09e54a74f9a841abd493be1b9ab))
* additions for I7 ([#882](https://github.com/SchweizerischeBundesbahnen/DAS/issues/882)) ([459c04e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/459c04e137f661d45ee010625549687f0df13c23))
* fix 15154 and add events ([#1064](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1064)) ([1d9e59d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1d9e59d3b868458a8ba62a8f4c393a81f8bf8119))
* fix 19240 and add event ([#1065](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1065)) ([75873b3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/75873b3ae588444a5a656506092654c24101d79e))
* fix massgebende Neigung ([e133f76](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e133f76e08130a52596343076b9d619283d9b10f))
* fix station speed and add Baumen station speed ([#890](https://github.com/SchweizerischeBundesbahnen/DAS/issues/890)) ([7f54397](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7f5439715c920ccead18b83f9f0331c708a3f98e))
* fix T20 and add events ([#1070](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1070)) ([89fe6f8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/89fe6f83cf4e86f1ee0b76b1ee47b8a20dd1c598))
* fix testdata T20 ([#1030](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1030)) ([fb611f8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/fb611f8953203ddecb43809c6b62817f8fa361df))
* fix version number for gradient ([#858](https://github.com/SchweizerischeBundesbahnen/DAS/issues/858)) ([88b24a7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/88b24a7a0a79895b07dd2e9f4efd8122eccaaba9))
* sfera mock readme ([#983](https://github.com/SchweizerischeBundesbahnen/DAS/issues/983)) ([b82bb51](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b82bb51b2eff03c2b07ea897255a6a21bd4b7ab2))
* testdata 19240 wil w ([#931](https://github.com/SchweizerischeBundesbahnen/DAS/issues/931)) ([93e411a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/93e411a21e4f945ac543c0eb8c0fc6a7d1a64be3))
* testdata 2266 AA-BS ([#1061](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1061)) ([2a3be9e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2a3be9e76c3a5a6534b5417a1ca2e505720b1a17))
* testdata for SIM ([#1026](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1026)) ([80b3dca](https://github.com/SchweizerischeBundesbahnen/DAS/commit/80b3dcad5c38acb8485d9b437e2fbe384db50867))
* testdata I7 add Infos to Helmaiche ([#908](https://github.com/SchweizerischeBundesbahnen/DAS/issues/908)) ([948b8a7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/948b8a7da9777630a9588a37f7b1196d7c64ab99))
* testdata i7 fr ([#918](https://github.com/SchweizerischeBundesbahnen/DAS/issues/918)) ([0ac6bd5](https://github.com/SchweizerischeBundesbahnen/DAS/commit/0ac6bd52debbbd9d615b1fbcb92de10a8be1d4d8))
* testdate SCB MOU 7318 ([#1003](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1003)) ([cf47fa2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/cf47fa28213434c569faac7fa159ffe7c2acaf44))

## [0.4.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.3.0...sfera_mock-v0.4.0) (2025-04-22)


### Features

* add RADN footnotes ([#625](https://github.com/SchweizerischeBundesbahnen/DAS/issues/625)) ([#762](https://github.com/SchweizerischeBundesbahnen/DAS/issues/762)) ([3c4324f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3c4324f13b0c2c5f79fab687f55cbffa152d18f7))
* radio channels get contactList ([#125](https://github.com/SchweizerischeBundesbahnen/DAS/issues/125)) ([#780](https://github.com/SchweizerischeBundesbahnen/DAS/issues/780)) ([43ccebe](https://github.com/SchweizerischeBundesbahnen/DAS/commit/43ccebe70ebee24cb55cd908093245c42c0ec9db))


### Bug Fixes

* **deps:** update dependency com.solace.spring.cloud:solace-spring-cloud-bom to v4.8.0 ([#787](https://github.com/SchweizerischeBundesbahnen/DAS/issues/787)) ([4205fbe](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4205fbe9e2126cc67df253ec2ae0036f1a151dfd))
* footnotes ([4b814d8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4b814d8093be877c2210bbed9270f32826f3b3a0))
* review of SFERA API ([#751](https://github.com/SchweizerischeBundesbahnen/DAS/issues/751)) ([b2e005f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b2e005f007c1b3f896b5a094e2b2446ee187bacc))
* sticky header and automatic advancement with footnotes ([#809](https://github.com/SchweizerischeBundesbahnen/DAS/issues/809)) ([850fbdc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/850fbdc4df0d5ed951419d634884a03490c5f048))


### Documentation

* 1671 and 1672 remove fake signals ([#745](https://github.com/SchweizerischeBundesbahnen/DAS/issues/745)) ([8b82a95](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8b82a950b86c5f6e3317caefaeaf261acc27a5ca))
* 1809 fix foot notes add events ([#776](https://github.com/SchweizerischeBundesbahnen/DAS/issues/776)) ([bd7c850](https://github.com/SchweizerischeBundesbahnen/DAS/commit/bd7c85074a1dfe3da453e20268654114dd9d7d8a))
* fix contact info and footnote ([#790](https://github.com/SchweizerischeBundesbahnen/DAS/issues/790)) ([87ae130](https://github.com/SchweizerischeBundesbahnen/DAS/commit/87ae13039a7b20df791da8c51314d593dd415df4))
* testdata 15154 TH-FRI ([#814](https://github.com/SchweizerischeBundesbahnen/DAS/issues/814)) ([f263ad2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f263ad219034b2c34417e85ea53b3f361805d7eb))

## [0.3.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.2.2...sfera_mock-v0.3.0) (2025-03-25)


### Features

* added communication network change. ([#372](https://github.com/SchweizerischeBundesbahnen/DAS/issues/372)) ([#658](https://github.com/SchweizerischeBundesbahnen/DAS/issues/658)) ([a0ef624](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a0ef62444b73ca30bfc3f85b94d34ba13bc527ad))
* added koa notification ([#624](https://github.com/SchweizerischeBundesbahnen/DAS/issues/624)) ([#688](https://github.com/SchweizerischeBundesbahnen/DAS/issues/688)) ([164b557](https://github.com/SchweizerischeBundesbahnen/DAS/commit/164b557ac3f824af3a1d77ce516f7c42847b9e67))
* added reduced journey overview ([#626](https://github.com/SchweizerischeBundesbahnen/DAS/issues/626)) ([#691](https://github.com/SchweizerischeBundesbahnen/DAS/issues/691)) ([49adc47](https://github.com/SchweizerischeBundesbahnen/DAS/commit/49adc475b0bedfabf07730523145fcc69c91f369))
* curves and km-board without speed data ([#478](https://github.com/SchweizerischeBundesbahnen/DAS/issues/478)) ([#656](https://github.com/SchweizerischeBundesbahnen/DAS/issues/656)) ([2020764](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2020764a51185a7de8a550a372ec16365422ef07))
* dynamic timestamps in JP ([#512](https://github.com/SchweizerischeBundesbahnen/DAS/issues/512)) ([#664](https://github.com/SchweizerischeBundesbahnen/DAS/issues/664)) ([8d19230](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8d19230f989d53ae835da85bfb5a306ec86f5694))
* implement session termination. ([#406](https://github.com/SchweizerischeBundesbahnen/DAS/issues/406)) ([#628](https://github.com/SchweizerischeBundesbahnen/DAS/issues/628)) ([4d0239d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4d0239d74c8681a8058220c9daf119f12c46eaba))
* manual triggers ([#622](https://github.com/SchweizerischeBundesbahnen/DAS/issues/622)) ([#650](https://github.com/SchweizerischeBundesbahnen/DAS/issues/650)) ([87e4811](https://github.com/SchweizerischeBundesbahnen/DAS/commit/87e48115803e36542bbdd2329de6c709a38415db))


### Bug Fixes

* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.4.4 ([#736](https://github.com/SchweizerischeBundesbahnen/DAS/issues/736)) ([d47ad4b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d47ad4b5d8b3083ad1600bbe56210a782a70ad55))
* **deps:** update dependency org.springframework.cloud:spring-cloud-dependencies to v2024.0.1 ([#719](https://github.com/SchweizerischeBundesbahnen/DAS/issues/719)) ([293f6f3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/293f6f35e8a9f7ae4a14fb738bf6ddd31ac43d71))


### Documentation

* 1809 add velocities ([#711](https://github.com/SchweizerischeBundesbahnen/DAS/issues/711)) ([986fe40](https://github.com/SchweizerischeBundesbahnen/DAS/commit/986fe403a5ab1f7a060aa026bb83fc454c236750))
* fix 1671 and add 1670 & 1672 ([#675](https://github.com/SchweizerischeBundesbahnen/DAS/issues/675)) ([caecafd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/caecafddbdd5e9f292a356fb7d3061013b728ddb))
* fix 1672 and 1671 ([#718](https://github.com/SchweizerischeBundesbahnen/DAS/issues/718)) ([8e6b97f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8e6b97f62dc70fd6f77038a7ceb0de094a0881a8))
* testdata for UX tests ([#669](https://github.com/SchweizerischeBundesbahnen/DAS/issues/669)) ([c018e5a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c018e5a19c7db0d3da350e58aa99429f203ad479))

## [0.2.2](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.2.1...sfera_mock-v0.2.2) (2025-02-25)


### Documentation

* fix 1809 ([#618](https://github.com/SchweizerischeBundesbahnen/DAS/issues/618)) ([d9b3936](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d9b39361035de2d893a224e5ec85abdf23a076b8))
* fix 1809 version number ([#619](https://github.com/SchweizerischeBundesbahnen/DAS/issues/619)) ([81d7c98](https://github.com/SchweizerischeBundesbahnen/DAS/commit/81d7c984e7e02a47e20fa8abb91094662ed07e2a))

## [0.2.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.2.0...sfera_mock-v0.2.1) (2025-02-24)


### Bug Fixes

* mock train 1809 path ([77d30fa](https://github.com/SchweizerischeBundesbahnen/DAS/commit/77d30fa56d6924dfd8a2d89507abacf90b4943bf))

## [0.2.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/sfera_mock-v0.1.0...sfera_mock-v0.2.0) (2025-02-24)


### ⚠ BREAKING CHANGES

* upgrade to SFERA v3 ([#578](https://github.com/SchweizerischeBundesbahnen/DAS/issues/578)) (#577)

### Features

* hide line speed and ASR above 40km/h on ETCS L2 segment. ([#120](https://github.com/SchweizerischeBundesbahnen/DAS/issues/120)) ([#586](https://github.com/SchweizerischeBundesbahnen/DAS/issues/586)) ([e197542](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e197542142c262455b9b45159d5288816974c2c2))
* upgrade to SFERA v3 ([#578](https://github.com/SchweizerischeBundesbahnen/DAS/issues/578)) ([#577](https://github.com/SchweizerischeBundesbahnen/DAS/issues/577)) ([df1d74c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/df1d74c614f8ca16d1abbef9e9a52c55e3a3f689))


### Bug Fixes

* **sfera_mock:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.4.3 ([#607](https://github.com/SchweizerischeBundesbahnen/DAS/issues/607)) ([4709922](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4709922c213be3e2f4e65cf5b57ba1d558ef92e2))


### Documentation

* monorepo structure and docs ([#585](https://github.com/SchweizerischeBundesbahnen/DAS/issues/585)) ([4e0b70f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4e0b70f93280618ed3abea084c1ada40c7f15c08))

## 0.1.0 (2025-02-07)


### Features

* add connection track and lineChange mock data to 9999 ([#136](https://github.com/SchweizerischeBundesbahnen/DAS/issues/136)) ([#439](https://github.com/SchweizerischeBundesbahnen/DAS/issues/439)) ([37405ce](https://github.com/SchweizerischeBundesbahnen/DAS/commit/37405ce2d9ef9620645182b04dc17fbd06f9c748))
* add mock data for additional speed restrictions ([#87](https://github.com/SchweizerischeBundesbahnen/DAS/issues/87)) ([#412](https://github.com/SchweizerischeBundesbahnen/DAS/issues/412)) ([4e06906](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4e06906777d3b53c896c03e27aa86aa74cfedfc0))
* add mockdate for balise, pfeiftafeln, levelcrossing and strassenbahn ([#224](https://github.com/SchweizerischeBundesbahnen/DAS/issues/224)) ([#480](https://github.com/SchweizerischeBundesbahnen/DAS/issues/480)) ([7358ab5](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7358ab5e105d916e32661ff0e9b5446e7e18e8e5))
* add test data for protection section ([#405](https://github.com/SchweizerischeBundesbahnen/DAS/issues/405)) ([319de6b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/319de6b759413b2182ae16923384a1fd0ca3893c))
* add TMS Connection, add Prefix to flavor, implement SP Request ([#331](https://github.com/SchweizerischeBundesbahnen/DAS/issues/331)) ([25270ee](https://github.com/SchweizerischeBundesbahnen/DAS/commit/25270eeed6384bb13168ffbc8481fb366c879cc1))
* add whistle, balise, tram area and levelcrossing ([#224](https://github.com/SchweizerischeBundesbahnen/DAS/issues/224)) ([#485](https://github.com/SchweizerischeBundesbahnen/DAS/issues/485)) ([27379a2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/27379a2bbdd991db8736f57f19eadddfb3dbaf7d))
* added CAB start and end signaling ([#82](https://github.com/SchweizerischeBundesbahnen/DAS/issues/82)) ([#442](https://github.com/SchweizerischeBundesbahnen/DAS/issues/442)) ([151f24e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/151f24e1d76c2911c2061fbbc0f95f414a634903))
* added curve points and main signals to train journey ([#82](https://github.com/SchweizerischeBundesbahnen/DAS/issues/82)) ([523ecca](https://github.com/SchweizerischeBundesbahnen/DAS/commit/523eccad303bdc1be04f696605152d255df88cdd))
* added punctuality display ([#122](https://github.com/SchweizerischeBundesbahnen/DAS/issues/122)) ([#473](https://github.com/SchweizerischeBundesbahnen/DAS/issues/473)) ([f9646b0](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f9646b0a72915d1f6dbc2b57e530c84f14fe5762))
* added visualization for two track with single track equipment. ([#82](https://github.com/SchweizerischeBundesbahnen/DAS/issues/82)) ([#536](https://github.com/SchweizerischeBundesbahnen/DAS/issues/536)) ([c20ac78](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c20ac78904c43826b3d283160940761b69ffb0e6))
* backend base with logging api ([#282](https://github.com/SchweizerischeBundesbahnen/DAS/issues/282)) ([dc29b19](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dc29b19d19d662e5053afbdd90ee01aecc4a23c0))
* implement anschlussgleise, anschlussweichen und Zahnstangen ([#136](https://github.com/SchweizerischeBundesbahnen/DAS/issues/136)) ([#447](https://github.com/SchweizerischeBundesbahnen/DAS/issues/447)) ([aee3fe1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/aee3fe1ebf226a16198e76f425fd247374a998de))
* implement betriebspunktabfolge ([#388](https://github.com/SchweizerischeBundesbahnen/DAS/issues/388)) ([9f36786](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9f367865190ffc91cc492891a84a9fa24f0c3a1a))
* implement brake series selection and speed display ([#89](https://github.com/SchweizerischeBundesbahnen/DAS/issues/89)) ([#469](https://github.com/SchweizerischeBundesbahnen/DAS/issues/469)) ([cd84c85](https://github.com/SchweizerischeBundesbahnen/DAS/commit/cd84c854df7dbf001294317e28673b4301a7075b))
* implement protection section ([#407](https://github.com/SchweizerischeBundesbahnen/DAS/issues/407)) ([731b2ad](https://github.com/SchweizerischeBundesbahnen/DAS/commit/731b2ad7b7ccdf66622d411165640a8df4e51559))
* mock sfera communication and add example JP and SP ([#323](https://github.com/SchweizerischeBundesbahnen/DAS/issues/323)) ([d44a434](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d44a43469a722e6381465358c0308c58174433ed))
* passing or stopping point information ([#386](https://github.com/SchweizerischeBundesbahnen/DAS/issues/386)) ([fc564a3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/fc564a3f07ec6d4984f52995b718863fcfa38e88))
* prepare sp with mock signals, track equipment, station speeds and curves ([#353](https://github.com/SchweizerischeBundesbahnen/DAS/issues/353)) ([d53ca8c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d53ca8c2bd4dbf1adfbae46f3ebe8c1731206fa1))
* publish sfera events ([#216](https://github.com/SchweizerischeBundesbahnen/DAS/issues/216)) ([#464](https://github.com/SchweizerischeBundesbahnen/DAS/issues/464)) ([b72d505](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b72d50545b2001b8229b766676800e235c2174ca))
* relatedTrainInformationRequest ([#216](https://github.com/SchweizerischeBundesbahnen/DAS/issues/216)) ([#468](https://github.com/SchweizerischeBundesbahnen/DAS/issues/468)) ([50bedbb](https://github.com/SchweizerischeBundesbahnen/DAS/commit/50bedbb221d3a82ffdb0a8aeea7734209811047e))
* remove exchange and support active driving mode ([#381](https://github.com/SchweizerischeBundesbahnen/DAS/issues/381)) ([ba8f9a2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ba8f9a232cc817da5e3c00f186612df8ea4815fd))
* train characteristics request/reply ([#216](https://github.com/SchweizerischeBundesbahnen/DAS/issues/216)) ([#465](https://github.com/SchweizerischeBundesbahnen/DAS/issues/465)) ([557a144](https://github.com/SchweizerischeBundesbahnen/DAS/commit/557a14427357928c0f4990ee003b034367e42b17))
* updated mock data for track equipment ([#82](https://github.com/SchweizerischeBundesbahnen/DAS/issues/82)) ([#441](https://github.com/SchweizerischeBundesbahnen/DAS/issues/441)) ([56bd01f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/56bd01f9da4e6af31cb436655510bd0573b6b6e1))
* webapp tc request ([#216](https://github.com/SchweizerischeBundesbahnen/DAS/issues/216)) ([#466](https://github.com/SchweizerischeBundesbahnen/DAS/issues/466)) ([25d357d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/25d357de01a095e4bee0f0ba0c1f4b486604f985))


### Bug Fixes

* **deps:** update dependency com.solace.spring.cloud:solace-spring-cloud-bom to v4.7.0 ([#531](https://github.com/SchweizerischeBundesbahnen/DAS/issues/531)) ([a60c450](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a60c45042287831d8ff8f76bab820998d11d45d6))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.3.5 ([#325](https://github.com/SchweizerischeBundesbahnen/DAS/issues/325)) ([11ed6ce](https://github.com/SchweizerischeBundesbahnen/DAS/commit/11ed6ce945a5619dc1bd1ff0cff2cc462fdf77d1))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.4.0 ([#424](https://github.com/SchweizerischeBundesbahnen/DAS/issues/424)) ([e325263](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e325263012fe6417f337ba951d7d5136ae4c2de7))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.4.1 ([#476](https://github.com/SchweizerischeBundesbahnen/DAS/issues/476)) ([07adf7d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/07adf7dbe81844325950c91de6ed3b7e2e09e2e2))
* **deps:** update dependency org.springframework.boot:spring-boot-starter-parent to v3.4.2 ([#527](https://github.com/SchweizerischeBundesbahnen/DAS/issues/527)) ([e8bdc1e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e8bdc1e50a614e1ede1ba0f6c8ab59bf4478241e))
* fix station speed parsing ([#491](https://github.com/SchweizerischeBundesbahnen/DAS/issues/491)) ([00f9a81](https://github.com/SchweizerischeBundesbahnen/DAS/commit/00f9a816c6d0d20140c02a7f37bf85aeb0846457))
* rename stopping location to halt to match newest spec ([#503](https://github.com/SchweizerischeBundesbahnen/DAS/issues/503)) ([b01331d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b01331d071e03bb7b617207b6f6cf660d5c0ecae))
* spring cloud dependencies ([#448](https://github.com/SchweizerischeBundesbahnen/DAS/issues/448)) ([ab17b62](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ab17b6247503d6bcee182828ac1ca5823b3e5d17))
* use nsp value for bracket station text ([#508](https://github.com/SchweizerischeBundesbahnen/DAS/issues/508)) ([#509](https://github.com/SchweizerischeBundesbahnen/DAS/issues/509)) ([04d1034](https://github.com/SchweizerischeBundesbahnen/DAS/commit/04d1034105fde62dc9c7ed66f920f4946cc500a9))


### Documentation

* events for 1513 OL-ZUE ([#543](https://github.com/SchweizerischeBundesbahnen/DAS/issues/543)) ([3c0ae01](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3c0ae01333835000573c31cf6a5b6869face8606))
* testdata for OL_ZUE ([#490](https://github.com/SchweizerischeBundesbahnen/DAS/issues/490)) ([7cdbac0](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7cdbac092ef713b55a0a009ad7e87c7145a1d530))


### Miscellaneous Chores

* release 0.1.0 ([e73de8e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e73de8ed6c8f44c533afcc709c822d14f554c065))

## Changelog
