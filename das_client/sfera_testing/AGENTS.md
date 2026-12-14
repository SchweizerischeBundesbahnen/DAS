# sfera_testing – Agent Guide

Testing-only functionality (SFERA testing events, warn-app simulation, SFERA mock support) that must not ship in the
prod flavor.

## Rules

- Only `app/lib/sfera_testing/enabled/` may import this package.
