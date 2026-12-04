install:
    @brew tap pelotech/tap && brew trust pelotech/tap
    @brew install pelotech/tap/smolbento
    @echo "  https://unsloth.ai/docs/basics/api 👀"


update:
    @brew update pelotech/tap/smolbento

validate:
    @bento kit validate ./opencode --kit-arg unsloth=$(pass show unsloth)

[default]
opencode: validate
    # allow the sandbox to reach the unsloth server (port 8888) exposed on the host
    @bento policy allow network --sandbox opencode localhost:8888
    @bento run --rm --name opencode ./opencode --kit-arg unsloth=$(pass show unsloth)

prune:
    @smolvm machine prune --name sbx-_builder
