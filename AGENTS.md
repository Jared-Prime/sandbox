# sandbox

A minimal sandbox targeting [smolvm](https://github.com/smol-machines/smolvm) with [pelotech/smolbento](https://github.com/pelotech/smolbento) using the [opencode](https://opencode.ai/) harness.

## OCI usage

The user SHOULD set `kit.allowedSources` to permit `ghcr.io/jared-prime/sandbox` when launching the pre-build image instead of the local checkout.

## debugging

The user SHOULD invoke the Doctor skill inside the session first, then describe the issue in full detail.

## 3rd party documentation

### docker

- [docker: kits](https://docs.docker.com/ai/sandboxes/customize)
- [docker: sandbox kit specification](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/SPEC-v3.md)

### opencode

- [opencode](https://opencode.ai/docs)

### smolvm / smolbento

- [smolvm](https://github.com/smol-machines/smolvm/tree/main/docs)
- [pelotech/smolbento](https://github.com/pelotech/smolbento/tree/main/docs)

### unsloth

- [unsloth: api](https://unsloth.ai/docs/basics/api)
- [unsloth: inkling](https://unsloth.ai/docs/models/inkling-2-mini)
- [unsloth: opencode](https://unsloth.ai/docs/integrations/opencode)
- [unsloth: sandboxing](https://unsloth.ai/docs/new/studio/sandboxing-in-unsloth#software-sandboxing-approach)
