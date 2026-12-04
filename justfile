[default]
opencode:
    # allow the sandbox to reach the unsloth server (port 8888) exposed on the host
    @bento policy allow network --sandbox opencode localhost:8888
    @bento run --rm --name opencode ./opencode --kit-arg unsloth=$(pass show unsloth)

prune:
    @smolvm machine prune --name sbx-_builder
