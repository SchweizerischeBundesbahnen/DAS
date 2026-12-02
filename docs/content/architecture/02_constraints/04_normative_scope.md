---
title: 2.4 Normative Scope
cascade:
  type: docs
---

This project covers the DAS On-Board component as defined in [UIC IRS 90940:Ed3](https://uic.org/com/enews/article/3rd-edition-of-the-sfera-protocol-available-now-including-all-on-board-devices).
Strictly speaking, the [DAS-Client](https://github.com/SchweizerischeBundesbahnen/DAS/blob/main/das_client/README.md) is the only application the engine driver uses on board. All other components in this project exist to support it.
For an overview, see the [high-level system architecture](../05_building_block_view/01_whitebox_view.md).

The SFERA protocol specified in UIC IRS 90940 provides international compatibility, but may also contain country-specific extensions (NSPs).

Out of scope:

* The traffic management system IM DAS-TS (also called IM DAS-Trackside).
* Operating aspects of the national data sources involved, for example TMS-VAD, the Swiss IM DAS-TS instance.
