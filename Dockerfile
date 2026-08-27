FROM python:3.12.11-slim-bookworm

LABEL org.opencontainers.image.source="https://github.com/cy556-like/anyio-transactional-text-codecs-image"
LABEL org.opencontainers.image.description="Reproducible agent environment for the DeepSWE AnyIO transactional text codecs task"
LABEL org.opencontainers.image.revision="b4e79a842706816eafc721e6203340af9a970469"

WORKDIR /app

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates git \
 && rm -rf /var/lib/apt/lists/*

ARG BASE_SHA=b4e79a842706816eafc721e6203340af9a970469
RUN git clone https://github.com/agronholm/anyio . \
 && git checkout -B main "$BASE_SHA"

RUN python -m pip install --no-cache-dir \
      "setuptools==80.9.0" \
      "setuptools-scm==9.2.2" \
      "pytest==9.0.2" \
      "pytest-mock==3.15.1" \
      "pytest-timeout==2.4.0" \
      "trustme==1.2.1" \
      "trio==0.34.0" \
 && python -m pip install --no-cache-dir --no-build-isolation -e .

RUN git remote remove origin \
 && for branch in $(git for-each-ref --format='%(refname:short)' refs/heads | grep -vx main); do git branch -D "$branch" || true; done \
 && for tag in $(git tag); do git tag -d "$tag"; done \
 && git reflog expire --expire=now --all \
 && git gc --prune=now \
 && test -z "$(git status --porcelain)"

RUN git config core.hooksPath /dev/null \
 && git config user.name "DeepSWE Agent" \
 && git config user.email "agent@local"

CMD ["/bin/bash"]
