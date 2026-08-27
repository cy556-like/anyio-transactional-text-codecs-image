# AnyIO transactional text codecs environment

This repository builds the public container image used by the DeepSWE task
`anyio-transactional-text-codecs`.

The image contains the `agronholm/anyio` repository at the immutable baseline
commit `b4e79a842706816eafc721e6203340af9a970469` and the pinned test dependencies.
It does not contain the task prompt, held-out tests, grader, or reference solution.

Image:

```text
ghcr.io/cy556-like/anyio-transactional-text-codecs:5.0.0
```
