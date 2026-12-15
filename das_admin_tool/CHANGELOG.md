# Changelog

## [0.9.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.8.1...das-admin-tool-v0.9.0) (2026-12-15)


### Features

* add feature flag TRAIN_SERIES_N_AVAILABLE ([#2908](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2908)) ([#3247](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3247)) ([b62a634](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b62a6343ba887fe1e5ea111f8dc12a9e3c8ee7c2))
* split RU admin role into reader and per-area writer roles ([#2314](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2314)) ([#3257](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3257)) ([1779abd](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1779abdc6afb5613cbf8d3b02566ce8caf5f618b))

## [0.8.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.8.0...das-admin-tool-v0.8.1) (2026-11-23)


### Bug Fixes

* pull nginx base image from nginx/nginx-unprivileged ([#3190](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3190)) ([9c4ddb1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/9c4ddb16f3e5471dcc2c52b6702a4f2360716171))

## [0.8.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.7.1...das-admin-tool-v0.8.0) (2026-11-17)


### Features

* add confirmation dialogs before deleting entries ([#3093](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3093)) ([#3099](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3099)) ([d482439](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d482439edbb260ef27188735d727aa306105e2d6))
* update translations ([#2764](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2764)) ([#3142](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3142)) ([61f03fe](https://github.com/SchweizerischeBundesbahnen/DAS/commit/61f03fe9d58478286f06cd8ca4487fd9d6abf4df))


### Bug Fixes

* failed bulk delete does not clear selection ([#3093](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3093)) ([d482439](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d482439edbb260ef27188735d727aa306105e2d6))
* unify deletion toast body ([#3093](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3093)) ([d482439](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d482439edbb260ef27188735d727aa306105e2d6))

## [0.7.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.7.0...das-admin-tool-v0.7.1) (2026-11-02)


### Bug Fixes

* **admin-tool:** remove unused Menu 1 sidebar link ([#3092](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3092)) ([7eb4b23](https://github.com/SchweizerischeBundesbahnen/DAS/commit/7eb4b237ff2c85bca2a732151fcae268b5faddff))
* **admin-tool:** show adblocker banner only when Instana script fails to load ([#3090](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3090)) ([74edcc1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/74edcc132510c1114a230ca60661d6ebbc25ae55))
* cap app version range to max 99999.99999.99999 ([#3024](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3024)) ([#3027](https://github.com/SchweizerischeBundesbahnen/DAS/issues/3027)) ([5b88235](https://github.com/SchweizerischeBundesbahnen/DAS/commit/5b8823536f9847e27f3e72f8b534947de4496296))

## [0.7.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.6.0...das-admin-tool-v0.7.0) (2026-09-17)


### Features

* add brake load slip detail toggle to admin tool ([#2640](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2640)) ([#2812](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2812)) ([6202f3e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/6202f3e6afb85cdc072a49a3f05baf5706775e25))
* translate admin tool ([#2719](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2719)) ([#2730](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2730)) ([994568b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/994568b8936bd962b20dd02f3cd8b0a8f468350b))

## [0.6.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.5.1...das-admin-tool-v0.6.0) (2026-08-10)


### Features

* add prettier and extend eslint ([#2433](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2433)) ([#2312](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2312)) ([b620fd1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/b620fd1ea0ccd0ae1bd4478caa0f877f2636ebd6))
* add ru feature tab to admin client ([#724](https://github.com/SchweizerischeBundesbahnen/DAS/issues/724)) ([#2416](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2416)) ([3e949e1](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3e949e19d4ad68b7d8c6c3096316d9baf66b2473))
* cargo formation update calculations and docs ([#1187](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1187)) ([#2489](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2489)) ([487d8b7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/487d8b7f0295be744b3ba1c83ad75359333f3848))
* manage companies ([#2224](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2224)) ([#2437](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2437)) ([27a7c0d](https://github.com/SchweizerischeBundesbahnen/DAS/commit/27a7c0d1595081a4cc07822c95d5b4f799f6a3a8))


### Bug Fixes

* check tenant id when login to admin tool ([#2423](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2423)) ([8ecfd21](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8ecfd21373b2764b2a366a4dd4d70b603940c6b4))
* companies and locations not always resolved ([#2422](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2422)) ([#2432](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2432)) ([53abba0](https://github.com/SchweizerischeBundesbahnen/DAS/commit/53abba046c2b05d05aa8b81b11692115226dfa24))
* do not require category to create ru indication ([#2492](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2492)) ([c781dac](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c781dacf414680fc4b3071229fd38f8abd2018cb))
* **instana:** moved to app-initializer ([#2488](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2488)) ([876b891](https://github.com/SchweizerischeBundesbahnen/DAS/commit/876b89189dfffd45671db40f35156bb5d0f3fdd5))
* ru indication required fields ([#2505](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2505)) ([#2543](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2543)) ([8cf2354](https://github.com/SchweizerischeBundesbahnen/DAS/commit/8cf2354ab4080d2e823935d7b2a53779f64ad4a9))

## [0.5.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.5.0...das-admin-tool-v0.5.1) (2026-07-14)


### Bug Fixes

* indications filtered when no category set ([#2420](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2420)) ([dc83841](https://github.com/SchweizerischeBundesbahnen/DAS/commit/dc838416aaab4c560c1003e6138c0b4cd4d5a166))

## [0.5.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.4.0...das-admin-tool-v0.5.0) (2026-07-13)


### Features

* add audit and companies to tables and columns ([#144](https://github.com/SchweizerischeBundesbahnen/DAS/issues/144)) ([#2205](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2205)) ([28c7aed](https://github.com/SchweizerischeBundesbahnen/DAS/commit/28c7aed5e2da928a62995a6ab17d805e8940da92))
* external links web ([#246](https://github.com/SchweizerischeBundesbahnen/DAS/issues/246)) ([#2190](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2190)) ([755560e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/755560e789fe5836fffc5ef902bcf266085a5508))
* manage companies ([#2121](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2121)) ([#2383](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2383)) ([898520e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/898520ed80790bb258e69bce1c36a3c55db41992))
* ru indication web ([#144](https://github.com/SchweizerischeBundesbahnen/DAS/issues/144)) ([#2163](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2163)) ([f838f25](https://github.com/SchweizerischeBundesbahnen/DAS/commit/f838f2571db2ecd34fcc71e80ff77c691595e57b))


### Bug Fixes

* admin tool ux improvements ([#2387](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2387)) ([200da7e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/200da7e95a4c6f1f2678135cbd541cfba4e9860d))
* companies api property ([#2366](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2366)) ([86948ea](https://github.com/SchweizerischeBundesbahnen/DAS/commit/86948eae3d79ca5cf88cf2c86d696af705d9f3cd))
* **dialog:** added close-button ([#246](https://github.com/SchweizerischeBundesbahnen/DAS/issues/246)) ([#2353](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2353)) ([54938b3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/54938b39df0b263ebaef419cd66abac6dc40be72))
* paginate e2e tests ([#2354](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2354)) ([4886b75](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4886b759650c7e536a35fd42892712b2f4f213a0))
* require text in ru indications ([#2347](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2347)) ([1d8b6c3](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1d8b6c3e28ae5bdc805981e06c42e099f24c0cd9))
* ru indication templates by tenant instead of companies ([#2355](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2355)) ([c53c04c](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c53c04c65126202e538813ea797ed510d86e8cf9))
* special holidays min date ([#2344](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2344)) ([bedcfd6](https://github.com/SchweizerischeBundesbahnen/DAS/commit/bedcfd69372be019ce33d89b18f974ad7e2d90b9))
* table column fixed width ([#2357](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2357)) ([95ed379](https://github.com/SchweizerischeBundesbahnen/DAS/commit/95ed37948b86cfda2713472f021e9625c5801164))

## [0.4.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.3.1...das-admin-tool-v0.4.0) (2026-06-01)


### Features

* admin notice templates ([#1626](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1626)) ([#2061](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2061)) ([3788ebb](https://github.com/SchweizerischeBundesbahnen/DAS/commit/3788ebbb47d8303d9b354de63229ea941ea94a43))
* manage special holidays web ([#1656](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1656)) ([#2126](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2126)) ([716869e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/716869e34802261a77ca9a8a92aa70d153839575))

## [0.3.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.3.0...das-admin-tool-v0.3.1) (2026-05-04)


### Bug Fixes

* auth client environments ([#2094](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2094)) ([e3fef8e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/e3fef8eaf939f726bc6d4703cee3480fb8f7085e))

## [0.3.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.2.0...das-admin-tool-v0.3.0) (2026-05-04)


### Features

* import locations ([#238](https://github.com/SchweizerischeBundesbahnen/DAS/issues/238)) ([#1981](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1981)) ([70736ab](https://github.com/SchweizerischeBundesbahnen/DAS/commit/70736ab19cfb9677d8bba4e55e7bd114cb260de4))
* manage app versions ([#1408](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1408)) ([#1937](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1937)) ([d24aaa9](https://github.com/SchweizerischeBundesbahnen/DAS/commit/d24aaa989a13010405e36a3adf86837b8199c297))


### Bug Fixes

* handle app versions conflicts ([#1966](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1966)) ([006ab49](https://github.com/SchweizerischeBundesbahnen/DAS/commit/006ab49eab815a52209abb631cde0476e58e5a45))
* update backend and mock to SFERA v4 ([#2000](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2000)) ([#2057](https://github.com/SchweizerischeBundesbahnen/DAS/issues/2057)) ([fc89e30](https://github.com/SchweizerischeBundesbahnen/DAS/commit/fc89e302a2bc68114d8ef4342d062f4d95fae00f))

## [0.2.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.1.1...das-admin-tool-v0.2.0) (2026-02-24)


### Features

* add menu items ([#212](https://github.com/SchweizerischeBundesbahnen/DAS/issues/212)) ([#1522](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1522)) ([c69e284](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c69e284b77cc91e06e6876d316f6a3d34c48c7f2))
* basic instana monitoring ([#212](https://github.com/SchweizerischeBundesbahnen/DAS/issues/212)) ([#1523](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1523)) ([a6d60d5](https://github.com/SchweizerischeBundesbahnen/DAS/commit/a6d60d551b4bf618d8876742820ba2a12fe2854a))


### Bug Fixes

* disable instana locally ([#1530](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1530)) ([ba2c353](https://github.com/SchweizerischeBundesbahnen/DAS/commit/ba2c3536dcf86dfac6cae684c2bde50443458a84))
* login button always showed ([#1519](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1519)) ([0a1ffa6](https://github.com/SchweizerischeBundesbahnen/DAS/commit/0a1ffa6f4eb8d76b7446ef7f0cfb7e308492cf9a))
* update angular v21 ([#1524](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1524)) ([1e0ce9b](https://github.com/SchweizerischeBundesbahnen/DAS/commit/1e0ce9be520a672a8f7d1333769c50a21a48663b))

## [0.1.1](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.1.0...das-admin-tool-v0.1.1) (2025-12-02)


### Bug Fixes

* auth redirect ([#1503](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1503)) ([c13f42e](https://github.com/SchweizerischeBundesbahnen/DAS/commit/c13f42eb28ae4509d8b49f690e865737f1c84e90))

## [0.1.0](https://github.com/SchweizerischeBundesbahnen/DAS/compare/das-admin-tool-v0.0.1...das-admin-tool-v0.1.0) (2025-12-02)


### Features

* authentication ([#212](https://github.com/SchweizerischeBundesbahnen/DAS/issues/212)) ([#1451](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1451)) ([4bf6ec6](https://github.com/SchweizerischeBundesbahnen/DAS/commit/4bf6ec6acef576913635f35d49666a907abf97ab))
* i18n initialization ([#212](https://github.com/SchweizerischeBundesbahnen/DAS/issues/212)) ([#1448](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1448)) ([39feeb2](https://github.com/SchweizerischeBundesbahnen/DAS/commit/39feeb26973ee37e9c3385a8aaf8b95370441787))
* initial admin tool ([#212](https://github.com/SchweizerischeBundesbahnen/DAS/issues/212)) ([#1438](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1438)) ([2d6a7ae](https://github.com/SchweizerischeBundesbahnen/DAS/commit/2d6a7ae652c5983fa4932f23da2a4895ff574ce0))


### Bug Fixes

* nginx conf ([#1450](https://github.com/SchweizerischeBundesbahnen/DAS/issues/1450)) ([72c23c7](https://github.com/SchweizerischeBundesbahnen/DAS/commit/72c23c78a3ee96ff3cfd53407a5f1e2b57a6cc06))
