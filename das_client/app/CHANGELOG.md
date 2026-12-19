# Changelog

## [0.58.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.57.0...das_client-v0.58.0) (2026-12-19)


### Features

* exclude non-prod code from prod flavor ([#2636](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2636)) ([#3270](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3270)) ([b190b5f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b190b5f87a115b6593c11775362da8974bf71875))
* force location permission when warnapp is enabled ([#3058](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3058)) ([#3262](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3262)) ([fd8fec8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/fd8fec860a54960d466042fc1b459452aae0fceb))
* make preload stoppable ([#2496](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2496)) ([#3283](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3283)) ([3bd77c6](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3bd77c6bf7add168569fcf3c75d532983f57ee35))


### Bug Fixes

* show station properties with empty speeds ([#3224](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3224)) ([#3274](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3274)) ([2b7254d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2b7254d5774b81d2028b06c042c9dba2b25ba98d))


### Performance Improvements

* calculate animation and render data only once and fix chevron listener leak ([#3293](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3293)) ([24488d7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/24488d771a0af4edd5631255f1917d8b2505be70))
* only notify sticky header listeners on change ([#3294](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3294)) ([5abebbd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5abebbdc4d24046e379f1f0e959b0477a1b94d89))
* reduce repaints, text layout leaks and quadratic lookups in journey table ([#3298](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3298)) ([6d6cc4a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6d6cc4a103c60ac5d1036d9d9f9dbcf54b872fdf))

## [0.57.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.56.1...das_client-v0.57.0) (2026-12-01)


### Features

* add feature flag TRAIN_SERIES_N_AVAILABLE ([#2908](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2908)) ([#3247](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3247)) ([b62a634](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b62a6343ba887fe1e5ea111f8dc12a9e3c8ee7c2))
* ignore brakeSeries from last station / bracket station ([#2907](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2907)) ([#3241](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3241)) ([b88b81e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b88b81ea316b9c4c022ff68c8f348cf3c9db9d67))
* use correlationID for reply of SFERA request ([#3026](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3026)) ([#3123](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3123)) ([06555bf](https://github.com/SchweizerischeBundesbahnen/DAS/commit/06555bff10cc48b45795b34ca8493b45c0386b00))


### Bug Fixes

* handle collapse state and sync of personal notes ([#1009](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1009)) ([#3147](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3147)) ([050b04e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/050b04e954632c7742eda5ba1c9f0a4fd47582d7))
* merge split local regulations ([#3145](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3145)) ([#3146](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3146)) ([d47736a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d47736a26339680b56f27bb296315e542beb8334))
* migrate jp-version to int ([#3171](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3171)) ([#3233](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3233)) ([4ede2a1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4ede2a1af24868a85974fcaefb1d62ffb51b02e6))
* prevent journey update during segment profile refresh ([#3149](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3149)) ([fa79b59](https://github.com/SchweizerischeBundesbahnen/DAS/commit/fa79b59a3c99b82994f23e9b9d3f6c15ffea4b54))
* rare crash when loading new train ([#2191](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2191)) ([#3201](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3201)) ([8946b50](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8946b50b9934560e6e97f8384d593eb680507244))
* send BCP 47 tag in Accept-Language header ([#3108](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3108)) ([b7a0ea4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b7a0ea43dcd96b2eb7155e4f5a2cb1f553888aea))

## [0.56.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.56.0...das_client-v0.56.1) (2026-10-28)


### Bug Fixes

* unescape after parsing nested xml  ([#3062](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3062)) ([4d1f2a2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4d1f2a28abbcdd054a31a0cbb29c9ee3d2d5dbba))
* unescape after parsing nested xml ([#3072](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3072)) ([9b2c9cf](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9b2c9cf5e9f1c4d7ae889437002bd15311ca2f0f))

## [0.56.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.55.0...das_client-v0.56.0) (2026-10-26)


### Features

* use chrome for service point portal when SOB is selected ([#2496](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2496)) ([#3010](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3010)) ([c9d8f57](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c9d8f57c9cec86ddd79c354b82cf4200b879ea4a))


### Bug Fixes

* show ru indication on every station with same locationCode ([#3011](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3011)) ([a7dac88](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a7dac8898e29b244cdae1bbe361c5dd47783c579))

## [0.55.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.54.0...das_client-v0.55.0) (2026-10-19)


### Features

* handle journey updates and overrides correctly ([#2940](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2940)) ([#2961](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2961)) ([cd23f67](https://github.com/SchweizerischeBundesbahnen/DAS/commit/cd23f67c4c0e0255a0e3a39679064a43f8709b53))
* implement switchback ([#2227](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2227)) ([#2955](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2955)) ([4723fb9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4723fb94a0439df9936033df5afcf83fbcf19e4f))
* protection section foreground color is always black ([#2219](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2219)) ([#2920](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2920)) ([835c809](https://github.com/SchweizerischeBundesbahnen/DAS/commit/835c809219c43af0970b1ec3ac7c62ef679ed350))
* repeated line foot notes are collapsed on second appearance ([#2219](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2219)) ([#2917](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2917)) ([ee926cf](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ee926cf1851e11748d543ccfb176ad7dd0f47a58))
* request initial related train information ([#2593](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2593)) ([#2931](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2931)) ([aba7170](https://github.com/SchweizerischeBundesbahnen/DAS/commit/aba7170a1e4de7595950b13d62b29050ead0c047))


### Bug Fixes

* readable and smaller client logs ([#2580](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2580)) ([#2930](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2930)) ([4b13c2a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4b13c2acca54a215019bb6e1b0a5c478a9a8cbba))

## [0.54.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.53.0...das_client-v0.54.0) (2026-10-05)


### Features

* added personal notes ([#1009](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1009)) ([#2894](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2894)) ([70ad4cb](https://github.com/SchweizerischeBundesbahnen/DAS/commit/70ad4cbcead2ebbed1e4ff0b45efaec1ee9619df))

## [0.53.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.52.0...das_client-v0.53.0) (2026-10-02)


### Features

* add acknowledgment of changes ([#2218](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2218)) ([#2875](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2875)) ([dc62dbb](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dc62dbb356b934443e7f72fcb648b8758b3ee70b))
* add border between brakedWeightSpeed and advisedSpeed columns ([#2219](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2219)) ([#2813](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2813)) ([4b514ac](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4b514ace634f385bd98fc16e2f47e3532fcd7d40))
* add privacy policy url launch in support page ([#1686](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1686)) ([#2807](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2807)) ([f97dace](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f97dace2646bdc1e05cd17b9e795bae720251195))
* change protection row background color to lemon ([#2219](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2219)) ([#2813](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2813)) ([4b514ac](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4b514ace634f385bd98fc16e2f47e3532fcd7d40))
* cleanup and rename diagnostic page to support page ([#2632](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2632)) ([#2807](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2807)) ([f97dace](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f97dace2646bdc1e05cd17b9e795bae720251195))
* closing journey displays popup when train is in motion ([#2219](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2219)) ([#2836](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2836)) ([9dcc587](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9dcc587d6247c79312144421cede29130121aaaa))
* company selection filter flow is simplified ([#2632](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2632)) ([#2807](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2807)) ([f97dace](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f97dace2646bdc1e05cd17b9e795bae720251195))
* floating departure process dialog button is displayed bottom right ([#2219](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2219)) ([#2813](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2813)) ([4b514ac](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4b514ace634f385bd98fc16e2f47e3532fcd7d40))
* merge profile and settings page ([#2632](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2632)) ([#2807](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2807)) ([f97dace](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f97dace2646bdc1e05cd17b9e795bae720251195))
* remove departure auth icon in favor of prefix ([#2219](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2219)) ([#2813](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2813)) ([4b514ac](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4b514ace634f385bd98fc16e2f47e3532fcd7d40))
* show brake load slip details depending on feature toggle ([#2641](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2641)) ([#2811](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2811)) ([06e169e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/06e169e4088c20e2f447f5656f624a6c8e6e1cc7))
* update drawer items ([#2632](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2632)) ([#2807](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2807)) ([f97dace](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f97dace2646bdc1e05cd17b9e795bae720251195))


### Bug Fixes

* adjust local regulations to new spec ([#1032](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1032)) ([#2814](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2814)) ([92fc3c7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/92fc3c720157de84acb8cb889d275cc52d84d85b))
* prompt login when reauthentication is required while no journey is active ([#2803](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2803)) ([#2805](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2805)) ([45ae578](https://github.com/SchweizerischeBundesbahnen/DAS/commit/45ae57814a21101c6c85e3c394e20af73e79c59b))
* time cell is now clickable in reduced overview ([#2895](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2895)) ([28ab742](https://github.com/SchweizerischeBundesbahnen/DAS/commit/28ab7420c65f8c6e59fb782468abbfce2f1fc2c3))

## [0.52.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.51.0...das_client-v0.52.0) (2026-09-14)


### Features

* add journey validation mode ([#2734](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2734)) ([#2779](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2779)) ([1526df7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1526df7ce05fb669f9cb84d42538ea48806bfe10))
* automatic scroll timer only reset by scroll gesture from user ([#1923](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1923)) ([#2774](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2774)) ([0bbf5ff](https://github.com/SchweizerischeBundesbahnen/DAS/commit/0bbf5ffcd85461e11520f6cf6fc50ea490eda8c8))
* update reduced journey overview ([#243](https://github.com/SchweizerischeBundesbahnen/DAS/issues/243)) ([#2791](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2791)) ([14e02d6](https://github.com/SchweizerischeBundesbahnen/DAS/commit/14e02d6f841e703cbebb0c5b6a66563b82aa1b50))


### Bug Fixes

* empty companies list after install ([#2775](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2775)) ([#2776](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2776)) ([ab4d5c5](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ab4d5c536659bc127ee3f21630f953b8257fe4a9))

## [0.51.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.50.1...das_client-v0.51.0) (2026-09-07)


### Features

* add transport paper launcher ([#1620](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1620)) ([#2589](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2589)) ([59e9dc2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/59e9dc269481a863a30b60929b0d3a68a1bbeb70))
* fixed point relevance indicator ([#1201](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1201)) ([#2617](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2617)) ([08c47b5](https://github.com/SchweizerischeBundesbahnen/DAS/commit/08c47b5a9faedafae87fcb390e5aff69ebefad5a))
* load companies over settings api ([#2223](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2223)) ([#2602](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2602)) ([e634e94](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e634e9406e8cf8dd1450038ded8f02337e2674cc))
* timed advancement works without sfera delay ([#2491](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2491)) ([#2614](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2614)) ([7aa43c7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7aa43c7d06777a801bdd3f1b5d0cdd39e0aa31fc))


### Bug Fixes

* companies not filtered correctly and endless loading screen with selected company ([#2704](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2704)) ([#2705](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2705)) ([cf7ebef](https://github.com/SchweizerischeBundesbahnen/DAS/commit/cf7ebefcd04821bf158b37d135b3a7ea6d2b88d0))
* show trainNumber instead of company code when multiple company matches ([#702](https://github.com/SchweizerischeBundesbahnen/DAS/issues/702)) ([#2731](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2731)) ([33f91d4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/33f91d4c77e11232ad0854673341f3a23b8dac2c))

## [0.50.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.50.0...das_client-v0.50.1) (2026-08-11)


### Bug Fixes

* add transaction to saving ru features locally ([#2257](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2257)) ([5963533](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5963533f8a000a1977de60c38ae5ee4692740b3f))
* adjust brake load slip titles ([#2140](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2140)) ([5963533](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5963533f8a000a1977de60c38ae5ee4692740b3f))
* avoid poison pill log file for splunk after 4xx ([#2578](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2578)) ([5963533](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5963533f8a000a1977de60c38ae5ee4692740b3f))
* close modal after brightness permission is given ([#2469](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2469)) ([#2611](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2611)) ([35e9808](https://github.com/SchweizerischeBundesbahnen/DAS/commit/35e980874bf3773e1d5550165e52e9627cd00d7a))

## [0.50.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.49.0...das_client-v0.50.0) (2026-08-07)


### Features

* add animation to notifications ([#1880](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1880)) ([#2552](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2552)) ([8b77645](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8b7764500ec2150493aca1dd816995b3630cb8e0))
* add planned time deviation display ([#2257](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2257)) ([#2539](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2539)) ([b16c0fc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b16c0fceffd65d03769512400019bbd3355ed54d))
* adjust text size and indicator color in brake load slip ([#1868](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1868)) ([#2530](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2530)) ([b7f426a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b7f426abdb8c8fed5dc33475c0c2f7af52790bf8))
* app starts per default into connecting with tms vad ([#2399](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2399)) ([#2524](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2524)) ([7a72014](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7a72014b2c8edeb7a53fc4c54885cd6a6d09632a))
* brake load slip modal enhancements ([#1867](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1867)) ([#2529](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2529)) ([ac7cb7f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ac7cb7f9fea06faf23149d098caa0a28daf90f6c))
* brake slip page does not update to position while open ([#1605](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1605)) ([#2532](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2532)) ([ae9fd6e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ae9fd6ef0c4bd734a6628bdd9b241279451eeda4))
* change preload to diagnostic page ([#2483](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2483)) ([#2538](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2538)) ([c3d0781](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c3d078182cd54872a6d53e2eea7dbee4d6cc60cf))
* highlight manual position & expand collapsed elements when moving backwards ([#1617](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1617)) ([#2563](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2563)) ([201f2dc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/201f2dc171523f74d8af7658bb774ec336c53c72))
* side modal close behavior on tap enhancements ([#1875](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1875)) ([#2527](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2527)) ([5015d39](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5015d39a473463496242a68f362827de2c6a8881))
* timed advancement after manual position ([#1314](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1314)) ([#2513](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2513)) ([47ad1c4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/47ad1c49132c34805c5a4edab7a1cee65854498b))


### Bug Fixes

* brake weight is not displayed in graduated speed tab ([#2264](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2264)) ([#2528](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2528)) ([07dcce0](https://github.com/SchweizerischeBundesbahnen/DAS/commit/07dcce031c5a842726de006621a1e217ddd9c2e3))

## [0.49.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.48.0...das_client-v0.49.0) (2026-07-29)


### Features

* adapt vehiclesWithBrakeDesign field in client formation run api ([#2302](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2302)) ([#2417](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2417)) ([8dadfeb](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8dadfeb053a29f9823422d587df80382e1217986))
* add search without evu ([#2286](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2286)) ([#2470](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2470)) ([a6c4414](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a6c4414a9314556ca62772555d637d343365d709))


### Bug Fixes

* level crossing sorting & journey loading fatal error ([#2170](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2170)) ([#2460](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2460)) ([daa698d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/daa698d93000ccd41e10c15e3bb66eae4ea46fe7))

## [0.48.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.47.0...das_client-v0.48.0) (2026-07-13)


### Features

* add link to stationportal to modal view ([#1485](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1485)) ([#2372](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2372)) ([a11f2f8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a11f2f83e182b51e521df2159af11ba4652a350b))
* add ru specific indications ([#700](https://github.com/SchweizerischeBundesbahnen/DAS/issues/700)) ([#2367](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2367)) ([38f8bd8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/38f8bd87009cc48583b2d1ac881406df617329c9))
* implemened timed advancement for specific routes ([#1419](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1419)) ([#2374](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2374)) ([8ebbc79](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8ebbc79d5feae1856ff4a441f6f43f1e0c28bbcd))


### Bug Fixes

* adjust supported operating mode for driver and fix DI error ([#2389](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2389)) ([#2390](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2390)) ([55cd0c8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/55cd0c885e7a2f431242d44cba369edffac10f17))
* adjusted short term changes priority ([#2144](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2144)) ([#2393](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2393)) ([894c4c1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/894c4c1b16dcc2cfc37c7362bb5695cc4c79d163))
* available start dates refresh when app resumed ([#1955](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1955)) ([#2391](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2391)) ([f31def8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f31def8653b9f896a548c0bc5c57f50624476780))
* departure process no longer shows while loading new journey ([#2262](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2262)) ([#2375](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2375)) ([64fa410](https://github.com/SchweizerischeBundesbahnen/DAS/commit/64fa41012c9a314c91ee635031a05cc2bbf8b313))
* endless loop on timed Service Point reached ([#2397](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2397)) ([89083d1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/89083d18338168ef1604e26d2944904c44414f24))
* planned release time should not be bold ([#1339](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1339)) ([#2388](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2388)) ([255e109](https://github.com/SchweizerischeBundesbahnen/DAS/commit/255e109a342d00e40ddc891a9c9c59d13a83298a))

## [0.47.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.46.0...das_client-v0.47.0) (2026-07-03)


### Features

* sim train is identified by train number ([#1126](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1126)) ([#2363](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2363)) ([f6fdd58](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f6fdd58c849c81878e2cb7c9dfbbfb0a10c3331a))


### Bug Fixes

* add identifier to balise and levelcrossing ([#2109](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2109)) ([#2349](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2349)) ([1a33986](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1a33986e6364582d86da0bd339c014794d8884f6))
* fix signal filters causing crash ([#2346](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2346)) ([0a66ba3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/0a66ba3483c2e06a33941a0875175bd05825f706))

## [0.46.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.45.0...das_client-v0.46.0) (2026-06-25)


### Features

* add customer oriented departure ([#148](https://github.com/SchweizerischeBundesbahnen/DAS/issues/148)) ([#2108](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2108)) ([f01d747](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f01d7477d4851b425000fb1f391a499878bb8a5a))
* add ECTS and track end signals ([#1628](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1628)) ([#1484](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1484)) ([#2323](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2323)) ([dac3e20](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dac3e20311fc0ef0ef2c33107e0f7cc17eba4a4e))
* add planned release time as departure time on stopping points ([#1339](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1339)) ([#2325](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2325)) ([b7b2496](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b7b2496d8010b1ff2c595f798174866b3a4c420b))
* implement ru specific links display ([#147](https://github.com/SchweizerischeBundesbahnen/DAS/issues/147)) ([#2313](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2313)) ([6cf4a0c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6cf4a0ceaac101a73f1557867dda2e84075dd9b3))


### Bug Fixes

* allow token read in background ([#2038](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2038)) ([#2171](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2171)) ([00bc18d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/00bc18daf1631940f0fae5c694643bb81c78ae9d))
* change screen orientation to sensorLandscape ([#2209](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2209)) ([#2333](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2333)) ([64ba412](https://github.com/SchweizerischeBundesbahnen/DAS/commit/64ba4122e78f00328c1cb197283dcdbeada775ed))
* handle DI Exceptions ([#2037](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2037)) ([#2168](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2168)) ([bfc3431](https://github.com/SchweizerischeBundesbahnen/DAS/commit/bfc343126f2c5517ea3fdf1e5fc3b56fb1e8526d))
* station sign layout with bracket station ([#2289](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2289)) ([669d1c7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/669d1c75a6ea5f698aa688785337f85a94e2b07b))
* update IT and FR translations ([#2303](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2303)) ([3629a54](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3629a549e5eddaf49a128a2a68e10ccd175c9aeb))

## [0.45.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.44.0...das_client-v0.45.0) (2026-05-21)


### Features

* implemented color priority for journey table ([#1125](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1125)) ([#2150](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2150)) ([935cc44](https://github.com/SchweizerischeBundesbahnen/DAS/commit/935cc44990a18a1e60144e5bba3f97244aa0794f))


### Bug Fixes

* modal sheet broken when navigating while open ([#2143](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2143)) ([f3fcba8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f3fcba85aac900c95126c187616f2839984d878e))

## [0.44.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.43.0...das_client-v0.44.0) (2026-05-20)


### Features

* add option to hide station signals ([#811](https://github.com/SchweizerischeBundesbahnen/DAS/issues/811)) ([#2111](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2111)) ([1b0e8fd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1b0e8fda90d0b1e5bdb532d7377646d8fcf6494a))
* add support for invalid sp updates ([#1967](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1967)) ([#2106](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2106)) ([17f88ae](https://github.com/SchweizerischeBundesbahnen/DAS/commit/17f88ae9bf9115cf06c43332e7dd0c79feb9f32d))
* consolidate sequential additional speed restrictions ([#566](https://github.com/SchweizerischeBundesbahnen/DAS/issues/566)) ([#2123](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2123)) ([8fc9a2f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8fc9a2f171503ff1d7154d8c72c3edd54cfa6135))
* display all sim changes in foot notes ([#1126](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1126)) ([#2104](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2104)) ([4e7c4f3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4e7c4f3c1ab07a6d01be29597871105828721350))
* use number keyboard when connected to TMS ([#547](https://github.com/SchweizerischeBundesbahnen/DAS/issues/547)) ([#2098](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2098)) ([852261b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/852261b6df8a40045aef696442dfd8d16a35d63e))


### Bug Fixes

* app expiration dialog is not dismissible ([#1407](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1407)) ([#2096](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2096)) ([971aadc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/971aadc2d3eaaad4d73fc87909f1f2a82a85a27a))
* hauled load displayed correctly ([#2125](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2125)) ([#2137](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2137)) ([7276fca](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7276fca62adf323b6c988f9bac483e62ce170f17))
* state management refactoring ([#1557](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1557)) ([#2135](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2135)) ([76d6add](https://github.com/SchweizerischeBundesbahnen/DAS/commit/76d6add1bb7a945033b2fb7142a63444786636ac))
* text style on calculated speeds ([#2131](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2131)) ([2969a8c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2969a8cf49b7fa27dcdf5d47e579c5d13ba5788f))
* various usability improvements ([#2134](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2134)) ([#2138](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2138)) ([81d53a9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/81d53a9aaf0eed95f8ff4a084816471f4c034b1f))

## [0.43.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.42.0...das_client-v0.43.0) (2026-05-04)


### Features

* add new amazing appicon ([#1537](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1537)) ([#2091](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2091)) ([7eeeb19](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7eeeb192703a336e0db5a3e517083a4312105d55))
* implement offline capability and reauthentication ([#1320](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1320)) ([#2078](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2078)) ([0fc57a1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/0fc57a1ada798ba416d0dd3e28565ef954847d5f))


### Bug Fixes

* deeplink no longer ignored when already on journey page ([#1852](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1852)) ([#2079](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2079)) ([9a23d4d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9a23d4d970966ceda45f8838904f6364a8ed6aa1))
* login page with dark mode ([#2093](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2093)) ([52250ea](https://github.com/SchweizerischeBundesbahnen/DAS/commit/52250ea891a0b99c0796c2653ce95133a744858c))

## [0.42.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.41.0...das_client-v0.42.0) (2026-05-01)


### Features

* add koa call notification and ui redesign ([#2015](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2015)) ([#2064](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2064)) ([1ae6585](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1ae6585e663aab534e7496bb8d9bd97b8b3cc6d9))
* support SFERA v4 for client ([#2001](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2001)) ([#2076](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2076)) ([6e3ef0d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6e3ef0d8af2575fdf8686779e2f80e9764156208))


### Bug Fixes

* departure process button is only shown after stop service points ([#627](https://github.com/SchweizerischeBundesbahnen/DAS/issues/627)) ([#2077](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2077)) ([dc6f4d3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dc6f4d3e84978ed3312d6690c585323153137099))

## [0.41.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.40.0...das_client-v0.41.0) (2026-04-28)


### Features

* added tour system urls ([#1724](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1724)) ([#2022](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2022)) ([e065efd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e065efd3a3e69891e4195dd5fafa19ed015b58a6))
* client checks valid app versions ([#1407](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1407)) ([#2053](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2053)) ([e0eae7b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e0eae7b85652592dbf2d86b4df82303a3deef226))
* reworked display of operational indication and foot notes ([#2019](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2019)) ([#2042](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2042)) ([5c2ebd4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5c2ebd40f2739d28b1ef99af1bf1a060a6a97263))
* update internationalization files and rm english language ([#1841](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1841)) ([#1985](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1985)) ([eb5fb52](https://github.com/SchweizerischeBundesbahnen/DAS/commit/eb5fb52b6763801d439605338c29c04ef9084f6d))


### Bug Fixes

* add empty tour system selection ([#2033](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2033)) ([3c00962](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3c00962da01bbf9ffa3bda17ace6f4461e588bf8))
* checklist departure vm adds event to closed stream ([#627](https://github.com/SchweizerischeBundesbahnen/DAS/issues/627)) ([#2036](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2036)) ([26dc215](https://github.com/SchweizerischeBundesbahnen/DAS/commit/26dc21590c34125764ff38f2d4602fc03e36caf5))
* improved preload stability and some small fixes ([#2016](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2016)) ([#2044](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2044)) ([1fb2786](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1fb278682bfbd2c9625204ab646a2e893990516e))
* make back to tour button floating ([#96](https://github.com/SchweizerischeBundesbahnen/DAS/issues/96)) ([#2045](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2045)) ([211111e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/211111e7bf51e30eda5c3e5145f94b7ebed4f372))
* show checklist button only when service point is stop ([#627](https://github.com/SchweizerischeBundesbahnen/DAS/issues/627)) ([#2017](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2017)) ([5961115](https://github.com/SchweizerischeBundesbahnen/DAS/commit/596111585c2e094cc71cb222254e410e0cdc74b4))

## [0.40.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.39.0...das_client-v0.40.0) (2026-04-02)


### Features

* add departure process checklist dialog and warning ([#627](https://github.com/SchweizerischeBundesbahnen/DAS/issues/627)) ([#1978](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1978)) ([30af84e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/30af84eaef7d8c46d116dfef691754cf4ceb5c3b))
* add links to tour system ([#96](https://github.com/SchweizerischeBundesbahnen/DAS/issues/96)) ([#1930](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1930)) ([f7edd9a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f7edd9a30403636a99a1a68e0dde1308f3ff2bc8))
* add suspicious segment profiles ([#409](https://github.com/SchweizerischeBundesbahnen/DAS/issues/409)) ([#1960](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1960)) ([ab39558](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ab395588ac13c3713af50e8e6fe0cdf8e27d9fac))


### Bug Fixes

* background of next stop does not flicker ([#1850](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1850)) ([#1934](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1934)) ([df75a53](https://github.com/SchweizerischeBundesbahnen/DAS/commit/df75a53b84ed2e99bc1b594835592f6b40eadec2))
* login page background on Android ([#1948](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1948)) ([ed91885](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ed918859111e563e0dc2a88a074478368fa9aadb))
* overhaul preload and fix UI lags while running ([#1940](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1940)) ([#1993](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1993)) ([b15383d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b15383d88ea824421ee3971e7946ab723be095bb))

## [0.39.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.38.0...das_client-v0.39.0) (2026-03-19)


### Features

* add locking out signals ([#453](https://github.com/SchweizerischeBundesbahnen/DAS/issues/453)) ([#1894](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1894)) ([3a35379](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3a353798b3da70884799c6b9a2e4d2823a6dea6c))
* add logout confirmation dialog ([#1870](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1870)) ([#1897](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1897)) ([909a625](https://github.com/SchweizerischeBundesbahnen/DAS/commit/909a6256a8740dc770579b11652287b4f8359191))
* advised speed is max line speed ([#1327](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1327)) ([#1896](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1896)) ([360a602](https://github.com/SchweizerischeBundesbahnen/DAS/commit/360a6022f6bc677c80052c2478bd7cbe31d41c83))


### Bug Fixes

* fix km cell modificationIndicator clipping ([#1921](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1921)) ([3fe3077](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3fe3077103dbd90cbd585a5a8a9516988eb4ec02))
* row icon is displayed even if station name too long ([#99](https://github.com/SchweizerischeBundesbahnen/DAS/issues/99)) ([#1892](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1892)) ([16b19ce](https://github.com/SchweizerischeBundesbahnen/DAS/commit/16b19ce01dcd54b560fd1bf567a0df3c69d6a241))
* stabilize table scrolling by using painted renderbox positions in next frame ([#1850](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1850)) ([#1922](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1922)) ([ed44f23](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ed44f23749655a9756426eccd65038a4daed6592))

## [0.38.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.37.0...das_client-v0.38.0) (2026-03-10)


### Features

* add advised speed hints ([#973](https://github.com/SchweizerischeBundesbahnen/DAS/issues/973)) ([#1797](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1797)) ([1a3cff1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1a3cff119f41a6a49b5b4e0a9461a0d62ec973cc))
* correct order of brake series in display ([#1573](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1573)) ([#1887](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1887)) ([3f78cc7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3f78cc7d6c06b2c038b9389373a0272f76e846c8))
* illustration in messages is neutral ([#1403](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1403)) ([#1886](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1886)) ([078d72a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/078d72a06f8b05612a934c88e11cc49aacb81f6c))
* radio channel change on entry signal ([#1237](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1237)) ([#1881](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1881)) ([5539278](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5539278aa3ee60a72f44387de3445dd6aa9446ac))


### Bug Fixes

* deeplinks not working when app is not running ([#1829](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1829)) ([262c34a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/262c34af142ad454e04a6d7984458275d7552026))
* set manual position correctly in paused mode ([#1849](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1849)) ([#1882](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1882)) ([65aa830](https://github.com/SchweizerischeBundesbahnen/DAS/commit/65aa83079a9203b9bae9fbe0a1071cfdb4f80a91))
* show notification on first brake slip and delete local data on 404 ([#1641](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1641), [#1848](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1848)) ([#1860](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1860)) ([ca48c0a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ca48c0a4d19c76e9f41d47db00c08a1fcb4dc119))
* updated available evu ([#1847](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1847)) ([#1862](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1862)) ([167bc8b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/167bc8b651b7839296f3dd65437d02753419c243))

## [0.37.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.36.0...das_client-v0.37.0) (2026-02-23)


### Features

* ignore TC updates after journey loaded ([#1416](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1416)) ([#1780](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1780)) ([98298b9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/98298b9b3187093db2ffc68f2dad70af43596214))
* prioritize notifications displaying maximum two ([#1402](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1402)) ([#1785](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1785)) ([8b2ecab](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8b2ecab4ad5861e62327efab34dbe238f4c665b2))
* show hidden stops ([#1542](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1542)) ([#1775](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1775)) ([0b02f48](https://github.com/SchweizerischeBundesbahnen/DAS/commit/0b02f48acd4ccfbf31ac1230b66c44b0e313cbe8))
* use icon for level crossings in ETCS level 2 ([#1429](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1429)) ([#1740](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1740)) ([7a6b0b9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7a6b0b92982df4ce39e6d674363fbe0261d1cd32))


### Bug Fixes

* disable apply button when brake series is not available ([#1793](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1793)) ([fad3319](https://github.com/SchweizerischeBundesbahnen/DAS/commit/fad3319a398206e0e7a93db8eb86c44c5c469301))
* fix sticky header display with collapsible rows ([#1738](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1738)) ([#1777](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1777)) ([c796cbb](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c796cbbd317df44dc0c855da9df6725d1fea8a2e))
* short term change in sight calculation handles train run rerouting correctly ([#99](https://github.com/SchweizerischeBundesbahnen/DAS/issues/99)) ([#1789](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1789)) ([4287438](https://github.com/SchweizerischeBundesbahnen/DAS/commit/42874381a7253398b5b7f1331d2cbcc6e0b8daf6))

## [0.36.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.35.0...das_client-v0.36.0) (2026-02-18)


### Features

* add ru and toursystem selection to user profile ([#427](https://github.com/SchweizerischeBundesbahnen/DAS/issues/427)) ([#1728](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1728)) ([5cd03b7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5cd03b7668eb9efc2d95f27abc8996989d7caf1c))
* add short term changes ([#99](https://github.com/SchweizerischeBundesbahnen/DAS/issues/99)) ([#1735](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1735)) ([5c6c09c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5c6c09ce4727fc5a71914d93a26771f8bef8a535))
* add Train Driver turnover to journey table ([#296](https://github.com/SchweizerischeBundesbahnen/DAS/issues/296)) ([#1737](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1737)) ([12bc372](https://github.com/SchweizerischeBundesbahnen/DAS/commit/12bc3721811a24dcb540645feb5161e96d77a5bd))
* added app link handling for train journeys ([#97](https://github.com/SchweizerischeBundesbahnen/DAS/issues/97)) ([#1730](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1730)) ([785d332](https://github.com/SchweizerischeBundesbahnen/DAS/commit/785d332f60eb0728b311c26a55e21d0f70bebbf7))
* implement preloal from S3 Bucket ([#928](https://github.com/SchweizerischeBundesbahnen/DAS/issues/928)) ([#1723](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1723)) ([dbb9d63](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dbb9d630599eb32c46efe40455b63589e8bcb1a4))
* visualize changes (update & deletes) of journey table ([#241](https://github.com/SchweizerischeBundesbahnen/DAS/issues/241)) ([#1695](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1695)) ([53b668a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/53b668adbf155406c22658255cbeedc9c4af06d1))


### Bug Fixes

* change brakeslip date display ([#1726](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1726)) ([089b86d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/089b86da6619147d0882a7fa0f2f5a685ea34249))
* chevron jumping when püa changes ([#1696](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1696)) ([6afe724](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6afe7249b70641bceca95474486a7a4d4efb0ed0))

## [0.35.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.34.0...das_client-v0.35.0) (2026-02-03)


### Features

* align stop on request icon in time cell ([#1101](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1101)) ([#1672](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1672)) ([c26641f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c26641f45d0b9ab0ff988c7072845c771a7efbec))
* change connectivity icon from ux testing events for i9 ([#1651](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1651)) ([#1685](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1685)) ([7f567aa](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7f567aa40f3c4d844775d5b391c05020ea1aea0f))
* handle and display errors from SFERA ([#652](https://github.com/SchweizerischeBundesbahnen/DAS/issues/652)) ([#1632](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1632)) ([6a4a631](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6a4a631b17001f14e3554fb5dc20effeeefae797))
* increase size of asterisk for dispatcher auth ([#1588](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1588)) ([#1680](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1680)) ([ec2c016](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ec2c016c22ebe58187e4892726b32bb41aa02471))
* reorder brake load slip UI ([#1618](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1618)) ([#1673](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1673)) ([54b0c81](https://github.com/SchweizerischeBundesbahnen/DAS/commit/54b0c81a48f8e653adda11627876b6d81749750b))


### Bug Fixes

* adapt formation update interval to one minute for I9 testing ([#1674](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1674)) ([a21f830](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a21f830e41810ad765d71117d607ca16b2a37de5))
* close brake load slip side modal when journey changes ([#1676](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1676)) ([df3d5ba](https://github.com/SchweizerischeBundesbahnen/DAS/commit/df3d5ba037940fb51a0e0be232b23731f32fa489))
* correct login page background ([#686](https://github.com/SchweizerischeBundesbahnen/DAS/issues/686)) ([#1669](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1669)) ([30959c6](https://github.com/SchweizerischeBundesbahnen/DAS/commit/30959c68a59a8484993659787986a1cd7d8c257d))
* refactoring and improvements ([#1595](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1595)) ([dfc90ef](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dfc90efdf1c62c0ed5b813f77501160441dfb1b5))

## [0.34.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.33.0...das_client-v0.34.0) (2026-01-08)


### Features

* add power grid overload notification ([#244](https://github.com/SchweizerischeBundesbahnen/DAS/issues/244)) ([#1556](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1556)) ([db1c2a2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/db1c2a2a6f9a738215d1c7522d0771eb5a11aab0))
* summarize graded curve speeds ([#584](https://github.com/SchweizerischeBundesbahnen/DAS/issues/584)) ([#1489](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1489)) ([c3aa807](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c3aa8073852ee7ca713fb1f930b8fd800120457b))


### Bug Fixes

* brake load slip table styling ([#1591](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1591)) ([8648bba](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8648bba75e6527611f1cfa2556859302fc2d6505))
* only show network change when type changes ([#1585](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1585)) ([40fcff6](https://github.com/SchweizerischeBundesbahnen/DAS/commit/40fcff6ec1d07a405bdb0f05e73d91923438e2c8))

## [0.33.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.32.0...das_client-v0.33.0) (2025-12-16)


### Features

* add brake slip modal ([#568](https://github.com/SchweizerischeBundesbahnen/DAS/issues/568)) ([#1536](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1536)) ([7951bdc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7951bdc2b4307f43f0686f50a87fa5c9f7a770df))
* add manual journey advancement ([#741](https://github.com/SchweizerischeBundesbahnen/DAS/issues/741)) ([#1548](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1548)) ([f5628bf](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f5628bfcfbab0d6ed72c1e60cd23bc99c31098d1))
* add prominent car carrier display ([#1383](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1383)) ([#1528](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1528)) ([9abdb49](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9abdb49499df2cefc0785d1a63bf372cc0e1952a))
* added departure dispatch notification ([#124](https://github.com/SchweizerischeBundesbahnen/DAS/issues/124)) ([#1551](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1551)) ([74682a4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/74682a4eefce92584a46560c5e290a3f86f1878d))
* brake slip updates and etag ([#695](https://github.com/SchweizerischeBundesbahnen/DAS/issues/695)) ([#1541](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1541)) ([21a7221](https://github.com/SchweizerischeBundesbahnen/DAS/commit/21a722137da0ad0ba4314741f14af7fda2ccec14))
* highlight brake slip changes ([#694](https://github.com/SchweizerischeBundesbahnen/DAS/issues/694)) ([#1549](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1549)) ([7e52e4d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7e52e4dc570f6c18a127c03966af21c47ef5c7a5))
* login page is improved ([#686](https://github.com/SchweizerischeBundesbahnen/DAS/issues/686)) ([#1555](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1555)) ([071fce2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/071fce29e6313c982a39149ddc5233c156cc67c5))

## [0.32.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.31.0...das_client-v0.32.0) (2025-12-08)


### Features

* add brake- and loadslip ([#692](https://github.com/SchweizerischeBundesbahnen/DAS/issues/692)) ([#1506](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1506)) ([19ee997](https://github.com/SchweizerischeBundesbahnen/DAS/commit/19ee997dad58e2f1cc6bca12736ed05c4a2e2f55))

## [0.31.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.30.0...das_client-v0.31.0) (2025-11-25)


### Features

* add departure authorization ([#226](https://github.com/SchweizerischeBundesbahnen/DAS/issues/226)) ([#1439](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1439)) ([25a36ad](https://github.com/SchweizerischeBundesbahnen/DAS/commit/25a36ad8a228e9465041672c47a4eac1b79ab5ab))
* add DIST to advised speeds ([#1401](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1401)) ([#1426](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1426)) ([ee5f02b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ee5f02b79a05c14e21fe5c74f1e943d6b83b79a5))
* add track group to service point ([#1072](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1072)) ([#1421](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1421)) ([00d1897](https://github.com/SchweizerischeBundesbahnen/DAS/commit/00d18973c23994cff7ae1ba727651bb87c5f93dd))
* advised speed is more prominently displayed ([#1271](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1271)) ([#1422](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1422)) ([80d8212](https://github.com/SchweizerischeBundesbahnen/DAS/commit/80d8212ab0b2c431aab53417af2121fed65a5f02))
* header redesign ([#1186](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1186)) ([#1423](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1423)) ([5d12973](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5d12973d6b7462d412b97fa29830ec75ebe4643e))
* unknown advised speeds are displayed to signals ([#1306](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1306)) ([#1427](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1427)) ([8063e95](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8063e951a86eaec2a956ad306c04862636f1011a))


### Bug Fixes

* communication network changes display ([#1404](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1404)) ([61d18d9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/61d18d95886b4e65fe26f2c6f9f16bf21038b7b6))
* fix footer flickering ([#1412](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1412)) ([3b7ad9a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3b7ad9a244cff0b5aca60c19e30e3072ef203c66))

## [0.30.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.29.0...das_client-v0.30.0) (2025-11-04)


### Features

* add all companies to the evu picker ([#482](https://github.com/SchweizerischeBundesbahnen/DAS/issues/482)) ([#1341](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1341)) ([dada212](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dada212a5194e9f3a0df8854370110ec0b9c955e))
* advised speeds over multiple segment profiles ([#1285](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1285)) ([#1364](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1364)) ([61a9be2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/61a9be2675dfbe6e6cc528b0e6372b692742d2de))
* hide time column for additional speed restriction modal ([#1219](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1219)) ([#1365](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1365)) ([61ce9bc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/61ce9bcfba48f3289b2b08dfa3175a4b706b3393))
* implement no replacement series available notification ([#938](https://github.com/SchweizerischeBundesbahnen/DAS/issues/938)) ([#1368](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1368)) ([c6338c1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c6338c10f68b50bccd23ec372b489f6aa3f87b1f))
* open search with tap on train number ([#1250](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1250)) ([#1366](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1366)) ([6441ce8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6441ce83604508699ccda07011995d205e96162a))


### Bug Fixes

* conjunct advised speed will not signal END but only play start sound ([#1364](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1364)) ([61a9be2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/61a9be2675dfbe6e6cc528b0e6372b692742d2de))
* refactor line- and calculated speed ([#1317](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1317)) ([#1382](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1382)) ([1907f30](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1907f302f67065fff01b5d1e1ffa89f349fb7af0))

## [0.29.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.28.0...das_client-v0.29.0) (2025-10-20)


### Features

* add interaction with WaRA app ([#242](https://github.com/SchweizerischeBundesbahnen/DAS/issues/242)) ([#1323](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1323)) ([70abdf3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/70abdf37b7cbcb1f4f2fc952855bc0471ec42cd2))
* add replacement series notification ([#507](https://github.com/SchweizerischeBundesbahnen/DAS/issues/507)) ([#1324](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1324)) ([49aa770](https://github.com/SchweizerischeBundesbahnen/DAS/commit/49aa7702821e6da4c554bc6180f250ba2730fea5))
* journeys with shunting movement ([#264](https://github.com/SchweizerischeBundesbahnen/DAS/issues/264)) ([#1346](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1346)) ([246bc09](https://github.com/SchweizerischeBundesbahnen/DAS/commit/246bc092163d021d8151ddf438fb5f20cbd9184f))
* open reduced overview by tapping next stop ([#1249](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1249)) ([#1318](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1318)) ([9e109e0](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9e109e0576d83a4fe21f904840a745c0be6805d6))
* precise network and communication channel ([#356](https://github.com/SchweizerischeBundesbahnen/DAS/issues/356)) ([#1165](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1165)) ([a63de11](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a63de11336fdc18afcb370ec0b1387980edcbdb4))
* show previous stop in header when on final stop of journey ([#1231](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1231)) ([#1319](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1319)) ([ab2b177](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ab2b177cfc4d913d6d713bf4aee30f9102ac5563))


### Bug Fixes

* add order priority for service points and signals ([#1316](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1316)) ([#1326](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1326)) ([54956ba](https://github.com/SchweizerischeBundesbahnen/DAS/commit/54956ba79985e973e443b4c463fdf59df8a408f9))
* sticky speed display ([#1100](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1100)) ([#1347](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1347)) ([47404af](https://github.com/SchweizerischeBundesbahnen/DAS/commit/47404af583d542f30598fe91a1fa20472ffe620c))
* various adjustments to chevron positioning ([#1238](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1238)) ([#1338](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1338)) ([e86dbb8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e86dbb8b10f0d5a282eb31ce9b5c5039a9e0b18f))

## [0.28.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.27.0...das_client-v0.28.0) (2025-10-13)


### Features

* add additional service points ([#258](https://github.com/SchweizerischeBundesbahnen/DAS/issues/258)) ([#1295](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1295)) ([e5bc6f1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e5bc6f12f5219b8d54ffe7a823e50bc1a080c178))
* add AutoComplete to railway undertaking selection [#596](https://github.com/SchweizerischeBundesbahnen/DAS/issues/596) ([#1291](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1291)) ([af3acf1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/af3acf162a025e9ae2c974128d0bd64f3085ac2b))
* add betweenBrackets to service points ([#600](https://github.com/SchweizerischeBundesbahnen/DAS/issues/600)) ([#1279](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1279)) ([602e934](https://github.com/SchweizerischeBundesbahnen/DAS/commit/602e934a56766070afcac93a4cb008a04d0879b8))
* added global error handling ([#687](https://github.com/SchweizerischeBundesbahnen/DAS/issues/687)) ([#1272](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1272)) ([90b0540](https://github.com/SchweizerischeBundesbahnen/DAS/commit/90b054050a47fc769db9940eb92af1ab95f4ddff))
* adjust display for balise with level crossings before and after service point ([#579](https://github.com/SchweizerischeBundesbahnen/DAS/issues/579)) ([#1292](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1292)) ([c2fefdd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c2fefdd22e3dee4b3bbf0dad67cb1ec01a68a952))
* date picker is restricted to yesterday, today and maybe tomorrow [#596](https://github.com/SchweizerischeBundesbahnen/DAS/issues/596) ([#1291](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1291)) ([af3acf1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/af3acf162a025e9ae2c974128d0bd64f3085ac2b))
* handle elements before first service point ([#498](https://github.com/SchweizerischeBundesbahnen/DAS/issues/498)) ([#1297](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1297)) ([a9a85e9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a9a85e913ddec25c351d1d1d74e7780c11a901b0))
* operationalTrainNumber is converted to uppercase when loading train journey [#596](https://github.com/SchweizerischeBundesbahnen/DAS/issues/596) ([#1291](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1291)) ([af3acf1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/af3acf162a025e9ae2c974128d0bd64f3085ac2b))
* reworked loading animation for DAS ([#514](https://github.com/SchweizerischeBundesbahnen/DAS/issues/514)) ([#1258](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1258)) ([cf576b0](https://github.com/SchweizerischeBundesbahnen/DAS/commit/cf576b0a52b5b5ac527b304b0a44cdf85399ff06))


### Bug Fixes

* increase volume for ADL and KOA ([#1270](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1270)) ([4628cf8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4628cf8d0a4ffc49fbd79d929418a53b708cfc7d))
* overlapping volume control on ADL sound ([#1305](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1305)) ([#1308](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1308)) ([4eb38ce](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4eb38ce719588bb1bef0bcd6580af257c5074e7e))
* scrollable align and connectivity fixes, some translations ([#1268](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1268)) ([87af873](https://github.com/SchweizerischeBundesbahnen/DAS/commit/87af873d7e87614b81429c0c2abf7a2e47a55bff))
* scrolling problems with reduced overview ([#1247](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1247)) ([#1282](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1282)) ([9b7b1a4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9b7b1a46bf5eb97877971592a1edbfe420220a50))
* timed advancement fixes ([#939](https://github.com/SchweizerischeBundesbahnen/DAS/issues/939)) ([#1261](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1261)) ([fa021b0](https://github.com/SchweizerischeBundesbahnen/DAS/commit/fa021b0cd6047b42df7efa27481c9783388c9633))

## [0.27.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.26.0...das_client-v0.27.0) (2025-09-16)


### Features

* activate / deactivate ru features ([#445](https://github.com/SchweizerischeBundesbahnen/DAS/issues/445)) ([#1233](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1233)) ([925756e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/925756e66c0c518b581313ee70287562312d7529))
* added local regulations ([#95](https://github.com/SchweizerischeBundesbahnen/DAS/issues/95)) ([#1225](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1225)) ([40fc074](https://github.com/SchweizerischeBundesbahnen/DAS/commit/40fc074f94856911aaef85ff0fefa1bb188ba0cc))

## [0.26.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.25.0...das_client-v0.26.0) (2025-09-09)


### Features

* add connection state display ([#119](https://github.com/SchweizerischeBundesbahnen/DAS/issues/119)) ([#1202](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1202)) ([a5342f4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a5342f4460a761c0d67307e9ca0fe7ef4a342c41))
* add logging to splunk ([#1007](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1007)) ([#1200](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1200)) ([9593a98](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9593a98490c243f8db827ee2291de7cc5d36170b))
* currentPosition and next stop are time dependent ([#766](https://github.com/SchweizerischeBundesbahnen/DAS/issues/766)) ([#1169](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1169)) ([cdf56f8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/cdf56f8b063f978fe2db9f8f6ccf184b76fa46d6))


### Bug Fixes

* change of app theme is slower on sticky header ([#874](https://github.com/SchweizerischeBundesbahnen/DAS/issues/874)) ([#1117](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1117)) ([ac4850f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ac4850f369b24a6408b067e6eed9b53653c21644))
* color on next stop with additional speed restriction ([#1147](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1147)) ([#1167](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1167)) ([acba67b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/acba67badbe222fb2e6004cddbf53f5c775adfed))

## [0.25.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.24.1...das_client-v0.25.0) (2025-08-15)


### Features

* added automatic advancement on invisible signals ([#662](https://github.com/SchweizerischeBundesbahnen/DAS/issues/662)) ([#1153](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1153)) ([719967e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/719967e287a5edbd00238eb3aef1b025741cd069))
* changing colors of next stop so they stick out more ([#981](https://github.com/SchweizerischeBundesbahnen/DAS/issues/981)) ([#1134](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1134)) ([7261312](https://github.com/SchweizerischeBundesbahnen/DAS/commit/72613120c14d1506b64c74f7ab5aeb181bbe0fe1))


### Bug Fixes

* journey not found and maybe performance problem ([#1147](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1147)) ([#1159](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1159)) ([ea440d2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ea440d2b76027e9c8d30c0d618ae32ff6c33869c))
* smaller client improvements and refactors ([#1146](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1146)) ([21d0b65](https://github.com/SchweizerischeBundesbahnen/DAS/commit/21d0b658d2f980f7c14371ba60a124ea27c33493))

## [0.24.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.24.0...das_client-v0.24.1) (2025-08-07)


### Bug Fixes

* change brightness sensitivity ([#101](https://github.com/SchweizerischeBundesbahnen/DAS/issues/101)) ([#1113](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1113)) ([6d17f5d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6d17f5df5d7ea4953247c0cdc725f3db80592b1a))
* dot indicator is moved top right in empty local speed cell ([#891](https://github.com/SchweizerischeBundesbahnen/DAS/issues/891)) ([#1143](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1143)) ([3b3a648](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3b3a6482fa426ce65fcf4ce6df9b035219310d10))
* signal names are abbreviated in all frames when modal open ([#980](https://github.com/SchweizerischeBundesbahnen/DAS/issues/980)) ([#1141](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1141)) ([26b1488](https://github.com/SchweizerischeBundesbahnen/DAS/commit/26b1488d1b92048117ddf4c71e9598bf4dd39012))

## [0.24.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.23.0...das_client-v0.24.0) (2025-08-05)


### Features

* add settings to show/hide decisive gradient ([#583](https://github.com/SchweizerischeBundesbahnen/DAS/issues/583)) ([#1127](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1127)) ([231c924](https://github.com/SchweizerischeBundesbahnen/DAS/commit/231c924853c3b5fe6c48bc0109085bd1f948ea4f))
* added ADL Message ([#228](https://github.com/SchweizerischeBundesbahnen/DAS/issues/228)) ([#1116](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1116)) ([5fd848d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5fd848d0a1eb6fbfc46f7639ebd098858ed1bc6b))
* departure times are underlined ([#259](https://github.com/SchweizerischeBundesbahnen/DAS/issues/259)) ([#1114](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1114)) ([736d247](https://github.com/SchweizerischeBundesbahnen/DAS/commit/736d2477ab11809d3c6320248ec6e76ebc1555a6))


### Bug Fixes

* take out the confirm button while choosing brake series ([#1123](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1123)) ([e2e575b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e2e575bb47571389dbf6ea157e3d29167cc54130))

## [0.23.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.22.0...das_client-v0.23.0) (2025-07-29)


### Features

* add uncoded operational indication ([#126](https://github.com/SchweizerischeBundesbahnen/DAS/issues/126)) ([#1092](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1092)) ([add604d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/add604d4953118be4163507e986c328c9da43646))
* color of dot indicator in dark mode is sky ([#907](https://github.com/SchweizerischeBundesbahnen/DAS/issues/907)) ([#1082](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1082)) ([d3bede9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d3bede9f196c18b55cd3d5a31f70d29d799b36ac))
* empty local speed can have blue indicator ([#891](https://github.com/SchweizerischeBundesbahnen/DAS/issues/891)) ([#1110](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1110)) ([4a14575](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4a14575c31d4a47e88c75d564c43e9356a0e618f))
* short signal names when modal is open ([#980](https://github.com/SchweizerischeBundesbahnen/DAS/issues/980)) ([#1108](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1108)) ([3143d35](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3143d353bbafcf54d5cf6bc5d3796367c083ed93))
* show sim corridor in modal sheet ([#940](https://github.com/SchweizerischeBundesbahnen/DAS/issues/940)) ([#1105](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1105)) ([40e5609](https://github.com/SchweizerischeBundesbahnen/DAS/commit/40e560917fd83851677d54b4cd890d4796a4b99d))


### Bug Fixes

* kilometreCell should show every km for balise ([#1086](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1086)) ([ae85aab](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ae85aab67c86a51cf8c677f779c7d40785f22cc6))
* reduction of calculated speed is displayed ([#88](https://github.com/SchweizerischeBundesbahnen/DAS/issues/88)) ([#1087](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1087)) ([4fdf40d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4fdf40ded262b293a799f5f8293481b0994cc6ca))
* update speed in speed-detail ([#1068](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1068)) ([b40ca55](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b40ca55a5bfa355e81c421efbe1ae5acb0257fde))

## [0.22.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.21.0...das_client-v0.22.0) (2025-07-08)


### Features

* add calculated speed ([#88](https://github.com/SchweizerischeBundesbahnen/DAS/issues/88)) ([#1080](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1080)) ([913054f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/913054f03fab2e3633d0cef2fc516ded192641e7))
* always display line speed in sticky header ([#932](https://github.com/SchweizerischeBundesbahnen/DAS/issues/932)) ([#1069](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1069)) ([539a16f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/539a16f1ec0434e6fe1e4348a37d621f92da3aa3))
* bahnhofseigenschaften  ([#127](https://github.com/SchweizerischeBundesbahnen/DAS/issues/127)) ([#1074](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1074)) ([66fe982](https://github.com/SchweizerischeBundesbahnen/DAS/commit/66fe982f4c325eab73b4413c4eb5f9b06f129928))
* client displays xx speeds ([#502](https://github.com/SchweizerischeBundesbahnen/DAS/issues/502)) ([#1038](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1038)) ([a7dab99](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a7dab9904bca4b36500b976a019872a53d290495))
* handle punctuality display when no update is sent ([#300](https://github.com/SchweizerischeBundesbahnen/DAS/issues/300)) ([#869](https://github.com/SchweizerischeBundesbahnen/DAS/issues/869)) ([3ba1c58](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3ba1c58f7621473ff2f1eb5a81b6ba027633807d))
* handling of missing data in detail modal ([#1040](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1040)) ([#1053](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1053)) ([9651bbd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9651bbd86ae6596df1edfdd70352cf161296154e))
* search journey with modal in loaded journey ([#456](https://github.com/SchweizerischeBundesbahnen/DAS/issues/456)) ([#1051](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1051)) ([ff232f5](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ff232f574d2e073839ff553170cd21cdefc59eb6))

## [0.21.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.20.0...das_client-v0.21.0) (2025-06-10)


### Features

* adjust koa notification styling ([#819](https://github.com/SchweizerischeBundesbahnen/DAS/issues/819)) ([#933](https://github.com/SchweizerischeBundesbahnen/DAS/issues/933)) ([c1afa26](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c1afa26fca7e4fad56313986176ecd8cf00313bd))
* consolidate complex additional speed restrictions ([#227](https://github.com/SchweizerischeBundesbahnen/DAS/issues/227)) ([#984](https://github.com/SchweizerischeBundesbahnen/DAS/issues/984)) ([c68068b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c68068b64ff6fcaddec38019b2e67b0c1b5efcee))
* only display AdditionalSpeedRestriction within journey time ([#911](https://github.com/SchweizerischeBundesbahnen/DAS/issues/911)) ([#966](https://github.com/SchweizerischeBundesbahnen/DAS/issues/966)) ([65e9318](https://github.com/SchweizerischeBundesbahnen/DAS/commit/65e9318f0b040d1f699a1e18e6e60c4a12bd47b6))
* warnfunktion geschlossenes signal ([#98](https://github.com/SchweizerischeBundesbahnen/DAS/issues/98)) ([#982](https://github.com/SchweizerischeBundesbahnen/DAS/issues/982)) ([7f6de3a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7f6de3af841ce1335fc5917080798907fb5329b5))


### Bug Fixes

* date format in additional speed restriction details ([#567](https://github.com/SchweizerischeBundesbahnen/DAS/issues/567)) ([#926](https://github.com/SchweizerischeBundesbahnen/DAS/issues/926)) ([30aeaea](https://github.com/SchweizerischeBundesbahnen/DAS/commit/30aeaea8a646db8ddb7afcbdc69abdf5197e6975))
* **deps:** update dependency audioplayers to v6 ([#903](https://github.com/SchweizerischeBundesbahnen/DAS/issues/903)) ([60225cb](https://github.com/SchweizerischeBundesbahnen/DAS/commit/60225cb0bb26a20a354b486b574db91b3f5b5c2a))
* reduced journey does not display speeds ([#883](https://github.com/SchweizerischeBundesbahnen/DAS/issues/883)) ([#919](https://github.com/SchweizerischeBundesbahnen/DAS/issues/919)) ([45f43ff](https://github.com/SchweizerischeBundesbahnen/DAS/commit/45f43ffe37c1b9090116c1343e7fad7855eb0f1c))
* warn function modal did not open and multiple equal events were ignored ([#963](https://github.com/SchweizerischeBundesbahnen/DAS/issues/963)) ([6092705](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6092705c1a3a85616a4163702137a0209b2e502e))

## [0.20.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.19.0...das_client-v0.20.0) (2025-05-18)


### Features

* added french, italian and english translations ([#121](https://github.com/SchweizerischeBundesbahnen/DAS/issues/121)) ([#909](https://github.com/SchweizerischeBundesbahnen/DAS/issues/909)) ([fa195be](https://github.com/SchweizerischeBundesbahnen/DAS/commit/fa195be93e6df758bdbf80238649ccb5add8b667))

## [0.19.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.18.1...das_client-v0.19.0) (2025-05-16)


### Features

* added details modal for additional speed restrictions ([#567](https://github.com/SchweizerischeBundesbahnen/DAS/issues/567)) ([#892](https://github.com/SchweizerischeBundesbahnen/DAS/issues/892)) ([b5468b8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b5468b8c686d9456fdd8d55e0d44d7146aa6f75c))
* planned and operational times ([#84](https://github.com/SchweizerischeBundesbahnen/DAS/issues/84)) ([#906](https://github.com/SchweizerischeBundesbahnen/DAS/issues/906)) ([54b53f3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/54b53f390f08df0edffd7c583fe920ef7ae9839d))
* warnApp sound is looped ([#876](https://github.com/SchweizerischeBundesbahnen/DAS/issues/876)) ([591281c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/591281c67a5b1638360bc16e1e5be066972704f0))

## [0.18.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.18.0...das_client-v0.18.1) (2025-05-13)


### Bug Fixes

* click on radio channel header opens last service point ([#866](https://github.com/SchweizerischeBundesbahnen/DAS/issues/866)) ([c744b69](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c744b69c2e4cd990536b3622c660d326acc2ee4e))
* correct log path, add delayAfterLogSendFailure to stop infinite log send attempts ([#862](https://github.com/SchweizerischeBundesbahnen/DAS/issues/862)) ([6d4772c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6d4772c7d68d406886639492b3aa58aca83225ab))
* do not display gradient columns if modal sheet open ([#873](https://github.com/SchweizerischeBundesbahnen/DAS/issues/873)) ([f1a2894](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f1a28941f4535142331eba0959b5595f4706045f))
* icon button animation in header for pause/start button ([#497](https://github.com/SchweizerischeBundesbahnen/DAS/issues/497)) ([#872](https://github.com/SchweizerischeBundesbahnen/DAS/issues/872)) ([ded9a4a](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ded9a4a9ac81fae5219544ca716dcd208166e8c9))
* show SIM in header ([#865](https://github.com/SchweizerischeBundesbahnen/DAS/issues/865)) ([ca1ca32](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ca1ca3203a735fc8bc9c6c18fbc73dc39d50f9a5))
* small ui changes ([#875](https://github.com/SchweizerischeBundesbahnen/DAS/issues/875)) ([2abf485](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2abf485655ad69d02b3d9c277c03a3513077e3a2))

## [0.18.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.17.0...das_client-v0.18.0) (2025-05-06)


### Features

* add indicator in header when multiple radio channels ([#229](https://github.com/SchweizerischeBundesbahnen/DAS/issues/229)) ([#836](https://github.com/SchweizerischeBundesbahnen/DAS/issues/836)) ([95966a4](https://github.com/SchweizerischeBundesbahnen/DAS/commit/95966a4121424644d4ee91a93bcee5df71ae8f2f))
* automatic advancement resets position after journey start ([#673](https://github.com/SchweizerischeBundesbahnen/DAS/issues/673)) ([#842](https://github.com/SchweizerischeBundesbahnen/DAS/issues/842)) ([d16afc7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d16afc77a2c93574428c3a574f771f4209994bc9))
* ideas on how to change brightness ([#564](https://github.com/SchweizerischeBundesbahnen/DAS/issues/564)) ([#810](https://github.com/SchweizerischeBundesbahnen/DAS/issues/810)) ([b7becd5](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b7becd5f581c373d44f2046ae5217c7e8573d061))
* massgebende neigung ([#225](https://github.com/SchweizerischeBundesbahnen/DAS/issues/225)) ([#841](https://github.com/SchweizerischeBundesbahnen/DAS/issues/841)) ([4c27956](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4c2795631c8cec9493b69ea8b1d6918d3c84a987))
* remove unnecessary XX from code ([#502](https://github.com/SchweizerischeBundesbahnen/DAS/issues/502)) ([#851](https://github.com/SchweizerischeBundesbahnen/DAS/issues/851)) ([7dee48c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7dee48c1fa45fe90e8adcde68082b47f98a80a40))


### Bug Fixes

* scroll behaviour ([#837](https://github.com/SchweizerischeBundesbahnen/DAS/issues/837)) ([8986928](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8986928fc76f63b6e0f826468fa91e9db2d37478))

## [0.17.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.16.0...das_client-v0.17.0) (2025-04-25)


### Features

* add always-on display when train_journey is opened ([#591](https://github.com/SchweizerischeBundesbahnen/DAS/issues/591)) ([#820](https://github.com/SchweizerischeBundesbahnen/DAS/issues/820)) ([5eaf631](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5eaf63147db3f74738e61c323b948b497c719886))
* added communication network and radio channels to detail modal sheet ([#229](https://github.com/SchweizerischeBundesbahnen/DAS/issues/229)) ([#824](https://github.com/SchweizerischeBundesbahnen/DAS/issues/824)) ([93b47b2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/93b47b27a876836d0b8ee715af63f710bcb3ffba))
* implement graduated speed info ([#231](https://github.com/SchweizerischeBundesbahnen/DAS/issues/231)) ([#831](https://github.com/SchweizerischeBundesbahnen/DAS/issues/831)) ([bfab300](https://github.com/SchweizerischeBundesbahnen/DAS/commit/bfab30046b2ba4893f121016ad2fb896c63551d1))

## [0.16.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.15.0...das_client-v0.16.0) (2025-04-22)


### Features

* basic modal sheet in train journey ([#497](https://github.com/SchweizerischeBundesbahnen/DAS/issues/497)) ([#807](https://github.com/SchweizerischeBundesbahnen/DAS/issues/807)) ([ca2d5b2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ca2d5b252f35bc86a484887c837bd4ca6e00a376))
* radio channels get contactList ([#125](https://github.com/SchweizerischeBundesbahnen/DAS/issues/125)) ([#780](https://github.com/SchweizerischeBundesbahnen/DAS/issues/780)) ([43ccebe](https://github.com/SchweizerischeBundesbahnen/DAS/commit/43ccebe70ebee24cb55cd908093245c42c0ec9db))


### Bug Fixes

* browserstack tests and overview ([#791](https://github.com/SchweizerischeBundesbahnen/DAS/issues/791)) ([5a3832b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5a3832bccbe6e3c550df25aa4f3d50e039275fd1))
* curve order and reduced overview screen ([#817](https://github.com/SchweizerischeBundesbahnen/DAS/issues/817)) ([dc8d71c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dc8d71c361e85357506b101419d9a9d662f7acda))
* fixing bugs from select journey and departure procedure ([#754](https://github.com/SchweizerischeBundesbahnen/DAS/issues/754)) ([e279ddd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e279ddd886b1177086cddba2a28c5e28b5892160))
* sticky header and automatic advancement with footnotes ([#809](https://github.com/SchweizerischeBundesbahnen/DAS/issues/809)) ([850fbdc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/850fbdc4df0d5ed951419d634884a03490c5f048))

## [0.15.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.14.2...das_client-v0.15.0) (2025-04-02)



### Bug Fixes

* empty release for CI purposes

## [0.14.2](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.14.1...das_client-v0.14.2) (2025-04-02)


### Bug Fixes

* radn footnotes ([#781](https://github.com/SchweizerischeBundesbahnen/DAS/issues/781)) ([08f444f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/08f444f993e58078f26a9a25104ac88df5746d08))

## [0.14.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.14.0...das_client-v0.14.1) (2025-03-30)


### Bug Fixes

* footnotes ([4b814d8](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4b814d8093be877c2210bbed9270f32826f3b3a0))

## [0.14.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.13.0...das_client-v0.14.0) (2025-03-28)


### Features

* add RADN footnotes ([#625](https://github.com/SchweizerischeBundesbahnen/DAS/issues/625)) ([#762](https://github.com/SchweizerischeBundesbahnen/DAS/issues/762)) ([3c4324f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3c4324f13b0c2c5f79fab687f55cbffa152d18f7))
* changed battery status design ([#590](https://github.com/SchweizerischeBundesbahnen/DAS/issues/590)) ([#747](https://github.com/SchweizerischeBundesbahnen/DAS/issues/747)) ([9f9e563](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9f9e56330d47718e70106e65020d58debec5d917))


### Bug Fixes

* bug of not showing last item in reduced_train_journey fixed ([#738](https://github.com/SchweizerischeBundesbahnen/DAS/issues/738)) ([2fc2f32](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2fc2f323c5a917a17974988324abe69f06f81427))

## [0.13.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.12.0...das_client-v0.13.0) (2025-03-21)


### Features

* day and night mode [#102](https://github.com/SchweizerischeBundesbahnen/DAS/issues/102) ([#682](https://github.com/SchweizerischeBundesbahnen/DAS/issues/682)) ([6f34475](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6f34475f528c9f96418eacc7764d4b418a9b0fad))


### Bug Fixes

* ux requested changes ([#725](https://github.com/SchweizerischeBundesbahnen/DAS/issues/725)) ([8b494fd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8b494fda5626dda83a020d1b613f66aa84c63818))

## [0.12.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.11.0...das_client-v0.12.0) (2025-03-18)


### Features

* added koa notification ([#624](https://github.com/SchweizerischeBundesbahnen/DAS/issues/624)) ([#688](https://github.com/SchweizerischeBundesbahnen/DAS/issues/688)) ([164b557](https://github.com/SchweizerischeBundesbahnen/DAS/commit/164b557ac3f824af3a1d77ce516f7c42847b9e67))
* added reduced journey overview ([#626](https://github.com/SchweizerischeBundesbahnen/DAS/issues/626)) ([#691](https://github.com/SchweizerischeBundesbahnen/DAS/issues/691)) ([49adc47](https://github.com/SchweizerischeBundesbahnen/DAS/commit/49adc475b0bedfabf07730523145fcc69c91f369))
* hide header while train is active ([#670](https://github.com/SchweizerischeBundesbahnen/DAS/issues/670)) ([#696](https://github.com/SchweizerischeBundesbahnen/DAS/issues/696)) ([57f2bd7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/57f2bd7921e0546966010b9e7f13ff52127c1e0c))
* updated koa sound ([dc1bdb6](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dc1bdb6b4fac4343dc4edbded1c9f2d03242a4ee))


### Bug Fixes

* add sound to warnapp ([#708](https://github.com/SchweizerischeBundesbahnen/DAS/issues/708)) ([82d40b3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/82d40b32fa1755199718cbcc1d9951269c1ce3c8))

## [0.11.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.10.1...das_client-v0.11.0) (2025-03-11)


### Features

* added communication network change. ([#372](https://github.com/SchweizerischeBundesbahnen/DAS/issues/372)) ([#658](https://github.com/SchweizerischeBundesbahnen/DAS/issues/658)) ([a0ef624](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a0ef62444b73ca30bfc3f85b94d34ba13bc527ad))
* added warn function modal sheet for ux testing. ([#623](https://github.com/SchweizerischeBundesbahnen/DAS/issues/623)) ([#679](https://github.com/SchweizerischeBundesbahnen/DAS/issues/679)) ([3d074d9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3d074d94a8823e36584a8088a408963404710f13))
* curves and km-board without speed data ([#478](https://github.com/SchweizerischeBundesbahnen/DAS/issues/478)) ([#656](https://github.com/SchweizerischeBundesbahnen/DAS/issues/656)) ([2020764](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2020764a51185a7de8a550a372ec16365422ef07))
* implement session termination. ([#406](https://github.com/SchweizerischeBundesbahnen/DAS/issues/406)) ([#628](https://github.com/SchweizerischeBundesbahnen/DAS/issues/628)) ([4d0239d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4d0239d74c8681a8058220c9daf119f12c46eaba))
* maneuver mode ([#646](https://github.com/SchweizerischeBundesbahnen/DAS/issues/646)) ([#680](https://github.com/SchweizerischeBundesbahnen/DAS/issues/680)) ([e4122a2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e4122a202545be307fe720d17fc2e1e38b0bcf3f))


### Bug Fixes

* correctly adjust current position to service point ([#676](https://github.com/SchweizerischeBundesbahnen/DAS/issues/676)) ([a3a3c8e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a3a3c8ec6e5280b13f4ca9dcdf4584655d987f8f))

## [0.10.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.10.0...das_client-v0.10.1) (2025-02-24)


### Bug Fixes

* android bottom padding ([e276798](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e276798edcb920c9b358ee998a46571bfd0f7808))

## [0.10.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.9.0...das_client-v0.10.0) (2025-02-24)


### ⚠ BREAKING CHANGES

* upgrade to SFERA v3 ([#578](https://github.com/SchweizerischeBundesbahnen/DAS/issues/578)) (#577)

### Features

* battery-status [#123](https://github.com/SchweizerischeBundesbahnen/DAS/issues/123) ([#574](https://github.com/SchweizerischeBundesbahnen/DAS/issues/574)) ([95ccf99](https://github.com/SchweizerischeBundesbahnen/DAS/commit/95ccf993644c5eb3ab136c2d749b17ab09954f91))
* hide line speed and ASR above 40km/h on ETCS L2 segment. ([#120](https://github.com/SchweizerischeBundesbahnen/DAS/issues/120)) ([#586](https://github.com/SchweizerischeBundesbahnen/DAS/issues/586)) ([e197542](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e197542142c262455b9b45159d5288816974c2c2))
* sticky header improvement ([#572](https://github.com/SchweizerischeBundesbahnen/DAS/issues/572)) ([#580](https://github.com/SchweizerischeBundesbahnen/DAS/issues/580)) ([9d941dc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9d941dc4183d304580e994ba526e23123e5c3294))
* upgrade to SFERA v3 ([#578](https://github.com/SchweizerischeBundesbahnen/DAS/issues/578)) ([#577](https://github.com/SchweizerischeBundesbahnen/DAS/issues/577)) ([df1d74c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/df1d74c614f8ca16d1abbef9e9a52c55e3a3f689))

## [0.9.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.8.0...das_client-v0.9.0) (2025-02-14)


### Features

* added visualization for single track without block equipment. ([#230](https://github.com/SchweizerischeBundesbahnen/DAS/issues/230)) ([#569](https://github.com/SchweizerischeBundesbahnen/DAS/issues/569)) ([45d2925](https://github.com/SchweizerischeBundesbahnen/DAS/commit/45d29253495367e25c8ec140ec154ad2103a8b99))
* automatische fortschaltung ([#94](https://github.com/SchweizerischeBundesbahnen/DAS/issues/94)) ([#553](https://github.com/SchweizerischeBundesbahnen/DAS/issues/553)) ([4642825](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4642825132bc223c1ce0203deaac84702c1fb8ea))
* improve fahrbild with chevron animation, item alignment and bottom spacing ([#94](https://github.com/SchweizerischeBundesbahnen/DAS/issues/94)) ([#570](https://github.com/SchweizerischeBundesbahnen/DAS/issues/570)) ([853ddd2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/853ddd233f3c4a3aaecd7cf4d2be2abc2f6d30fd))

## [0.8.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.7.0...das_client-v0.8.0) (2025-02-03)


### Features

* added visualization for two track with single track equipment. ([#82](https://github.com/SchweizerischeBundesbahnen/DAS/issues/82)) ([#536](https://github.com/SchweizerischeBundesbahnen/DAS/issues/536)) ([c20ac78](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c20ac78904c43826b3d283160940761b69ffb0e6))


### Bug Fixes

* do not show BU count on expanded balises ([#532](https://github.com/SchweizerischeBundesbahnen/DAS/issues/532)) ([a5852db](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a5852db88b8b945549fea31bac5643ef8212ccf0))
* rename stopping location to halt to match newest spec ([#503](https://github.com/SchweizerischeBundesbahnen/DAS/issues/503)) ([b01331d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b01331d071e03bb7b617207b6f6cf660d5c0ecae))
* use nsp value for bracket station text ([#508](https://github.com/SchweizerischeBundesbahnen/DAS/issues/508)) ([#509](https://github.com/SchweizerischeBundesbahnen/DAS/issues/509)) ([04d1034](https://github.com/SchweizerischeBundesbahnen/DAS/commit/04d1034105fde62dc9c7ed66f920f4946cc500a9))

## [0.7.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.6.0...das_client-v0.7.0) (2025-01-20)


### Features

* add whistle, balise, tram area and levelcrossing ([#224](https://github.com/SchweizerischeBundesbahnen/DAS/issues/224)) ([#485](https://github.com/SchweizerischeBundesbahnen/DAS/issues/485)) ([27379a2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/27379a2bbdd991db8736f57f19eadddfb3dbaf7d))
* added graduated station speed. ([#82](https://github.com/SchweizerischeBundesbahnen/DAS/issues/82)) ([#484](https://github.com/SchweizerischeBundesbahnen/DAS/issues/484)) ([8af6cf9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8af6cf91a9ea22082f39df2ff73fcce215cfaea9))
* added punctuality display ([#122](https://github.com/SchweizerischeBundesbahnen/DAS/issues/122)) ([#473](https://github.com/SchweizerischeBundesbahnen/DAS/issues/473)) ([f9646b0](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f9646b0a72915d1f6dbc2b57e530c84f14fe5762))


### Bug Fixes

* **deps:** update dependency flutter_bloc to v9 ([#496](https://github.com/SchweizerischeBundesbahnen/DAS/issues/496)) ([1b74d01](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1b74d01697c5401c2cd9f02795eae0948204a9be))
* fix station speed parsing ([#491](https://github.com/SchweizerischeBundesbahnen/DAS/issues/491)) ([00f9a81](https://github.com/SchweizerischeBundesbahnen/DAS/commit/00f9a816c6d0d20140c02a7f37bf85aeb0846457))
* fixed the padding in the punctuality display ([#122](https://github.com/SchweizerischeBundesbahnen/DAS/issues/122)) ([#501](https://github.com/SchweizerischeBundesbahnen/DAS/issues/501)) ([17511ff](https://github.com/SchweizerischeBundesbahnen/DAS/commit/17511ffa1cf48472df2d46a31e912349b181006e))

## [0.6.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.5.0...das_client-v0.6.0) (2025-01-06)


### Features

* added CAB start and end signaling ([#82](https://github.com/SchweizerischeBundesbahnen/DAS/issues/82)) ([#442](https://github.com/SchweizerischeBundesbahnen/DAS/issues/442)) ([151f24e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/151f24e1d76c2911c2061fbbc0f95f414a634903))
* added next stop ([#200](https://github.com/SchweizerischeBundesbahnen/DAS/issues/200)) ([#438](https://github.com/SchweizerischeBundesbahnen/DAS/issues/438)) ([948373c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/948373c0b6c99f51383fcf6f67387ddb82dfce30))
* added visualization of non standard track equipment ([#82](https://github.com/SchweizerischeBundesbahnen/DAS/issues/82)) ([#470](https://github.com/SchweizerischeBundesbahnen/DAS/issues/470)) ([c4f83eb](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c4f83ebc8a55929e9e38bb86837633cc901dd1cf))
* implement anschlussgleise, anschlussweichen und Zahnstangen ([#136](https://github.com/SchweizerischeBundesbahnen/DAS/issues/136)) ([#447](https://github.com/SchweizerischeBundesbahnen/DAS/issues/447)) ([aee3fe1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/aee3fe1ebf226a16198e76f425fd247374a998de))
* implement brake series selection and speed display ([#89](https://github.com/SchweizerischeBundesbahnen/DAS/issues/89)) ([#469](https://github.com/SchweizerischeBundesbahnen/DAS/issues/469)) ([cd84c85](https://github.com/SchweizerischeBundesbahnen/DAS/commit/cd84c854df7dbf001294317e28673b4301a7075b))

## [0.5.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.4.0...das_client-v0.5.0) (2024-11-29)


### Features

* added curve points and main signals to train journey ([#82](https://github.com/SchweizerischeBundesbahnen/DAS/issues/82)) ([523ecca](https://github.com/SchweizerischeBundesbahnen/DAS/commit/523eccad303bdc1be04f696605152d255df88cdd))


### Bug Fixes

* ios build error ([0f8390e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/0f8390edf361f2f61cd1b775ad080ed6bbb81980))

## [0.4.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.3.2...das_client-v0.4.0) (2024-11-28)


### Features

* implement langsamfahrstellen ([#87](https://github.com/SchweizerischeBundesbahnen/DAS/issues/87)) ([#413](https://github.com/SchweizerischeBundesbahnen/DAS/issues/413)) ([4fd494c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4fd494cc2a3a6d1d58a5c1a0924ac729801ccbe0))


### Bug Fixes

* update dependency to fix android login problem ([2aa4bc0](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2aa4bc054876905d0da7d55b77ebbf0540a52ff8))

## [0.3.2](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.3.1...das_client-v0.3.2) (2024-11-25)


### Bug Fixes

* dummy change for new build ([f6b8c44](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f6b8c443bb4fae3c778cd9f0397b482088aee015))

## [0.3.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.3.0...das_client-v0.3.1) (2024-11-25)


### Bug Fixes

* require fullscreen ([0d37832](https://github.com/SchweizerischeBundesbahnen/DAS/commit/0d3783291e63e1d137f27ec7f975d298a633fbf3))

## [0.3.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.2.1...das_client-v0.3.0) (2024-11-25)


### Features

* add TMS Connection, add Prefix to flavor, implement SP Request ([#331](https://github.com/SchweizerischeBundesbahnen/DAS/issues/331)) ([25270ee](https://github.com/SchweizerischeBundesbahnen/DAS/commit/25270eeed6384bb13168ffbc8481fb366c879cc1))
* adding navigation drawer ([#299](https://github.com/SchweizerischeBundesbahnen/DAS/issues/299)) ([8890805](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8890805983adf4a26bc1fc141a8836d1c841ed1c))
* base structure of train journey table ([#79](https://github.com/SchweizerischeBundesbahnen/DAS/issues/79)) ([c90a5be](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c90a5beb9babefdefd5fa66118fb892cfff9324e))
* basic fahrbild header with static data and ADL notification. ([#79](https://github.com/SchweizerischeBundesbahnen/DAS/issues/79)) ([f076f44](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f076f44b497cf95f64342bd8aadaee66f189ce66))
* force landscape orientation ([#358](https://github.com/SchweizerischeBundesbahnen/DAS/issues/358)) ([0f80fb0](https://github.com/SchweizerischeBundesbahnen/DAS/commit/0f80fb0fa5e0b8061714c69dd9eea8fa11f87930))
* grundaufbau mobile app ([#290](https://github.com/SchweizerischeBundesbahnen/DAS/issues/290)) ([97bfc73](https://github.com/SchweizerischeBundesbahnen/DAS/commit/97bfc73a99a53dd9ecbfa51b1be5f5d2b1abafb2))
* implement betriebspunktabfolge ([#388](https://github.com/SchweizerischeBundesbahnen/DAS/issues/388)) ([9f36786](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9f367865190ffc91cc492891a84a9fa24f0c3a1a))
* implement logging service ([#336](https://github.com/SchweizerischeBundesbahnen/DAS/issues/336)) ([e23c252](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e23c25295b159e25c7729b3ba8dc9274c46bef57))
* implement protection section ([#407](https://github.com/SchweizerischeBundesbahnen/DAS/issues/407)) ([731b2ad](https://github.com/SchweizerischeBundesbahnen/DAS/commit/731b2ad7b7ccdf66622d411165640a8df4e51559))
* implement roles in mobile ([#373](https://github.com/SchweizerischeBundesbahnen/DAS/issues/373)) ([a20c5fc](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a20c5fc4b76e2496d037607c8056a75b0e46415b))
* implement train journey search ([#369](https://github.com/SchweizerischeBundesbahnen/DAS/issues/369)) ([adf7fb9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/adf7fb915cec4e55a60dce36ed0c59b5c91c60f1))


### Bug Fixes

* **deps:** update dependency device_info_plus to v11 ([#292](https://github.com/SchweizerischeBundesbahnen/DAS/issues/292)) ([5e08abd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5e08abdd6382babfbc43d19f7b0d62b04c3b49bf))
* **deps:** update dependency get_it to v8 ([#276](https://github.com/SchweizerischeBundesbahnen/DAS/issues/276)) ([a430702](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a4307022565ed94bb43e03d2d6ed19303a5cd6dd))
* **deps:** update dependency junit:junit to v4.13.2 ([#178](https://github.com/SchweizerischeBundesbahnen/DAS/issues/178)) ([4bc903c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4bc903c1c3fc914d94395e3188d0cdc12781a79e))
* driving mode, mock backend url, message header attributes ([#326](https://github.com/SchweizerischeBundesbahnen/DAS/issues/326)) ([4524d31](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4524d31379c02c13452b9fbfd22e4fb1c3b59cdc))

## [0.2.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.2.0...das_client-v0.2.1) (2024-08-06)


### Bug Fixes

* allow to close fahrbild ([#154](https://github.com/SchweizerischeBundesbahnen/DAS/issues/154)) ([8d2e9ae](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8d2e9aec97dd69414e75feac0812221c489bd9df))

## [0.2.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das_client-v0.2.0...das_client-v0.1.0) (2024-08-06)


### Features

* android deployment ([#153](https://github.com/SchweizerischeBundesbahnen/DAS/issues/153)) ([7949bdf](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7949bdff27a4c3cd141cdb810cd51c49537a2e7e))
* browserstack ([#140](https://github.com/SchweizerischeBundesbahnen/DAS/issues/140)) ([8396452](https://github.com/SchweizerischeBundesbahnen/DAS/commit/83964524f676d1e0c62581d8db545fdef22ee354))
* das client durchstich ([#117](https://github.com/SchweizerischeBundesbahnen/DAS/issues/117)) ([62933d6](https://github.com/SchweizerischeBundesbahnen/DAS/commit/62933d6ddca14e7eab11d898881f2a922ceabc2c))
* iOS Signing and deployment ([#152](https://github.com/SchweizerischeBundesbahnen/DAS/issues/152)) ([141463f](https://github.com/SchweizerischeBundesbahnen/DAS/commit/141463fa90e1adfedd9178c16f0c1e1b6ebeeb63))

### Bug Fixes

### Miscellaneous Chores
