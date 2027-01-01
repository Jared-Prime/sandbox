export UNSLOTH_API_KEY := `op read op://dev/unsloth/credential`
export GITHUB_PAT := `op read op://dev/github/credential`
export RADIUS_API_KEY := `op read op://dev/radius/credential`
export KAGI_API_KEY := `op read op://dev/kagi/credential`

install:
    @brew tap pelotech/tap && brew trust pelotech/tap
    @brew install pelotech/tap/smolbento
    @echo "  https://unsloth.ai/docs/basics/api 👀"

update:
    @brew update pelotech/tap/smolbento

prune:
    @smolvm machine prune --name sbx-_builder
    @bento prune

validate name:
    bento kit validate ./{{name}}

[default]
develop: (validate "pi")
    @bento policy allow network --sandbox dev localhost:8888
    bento run --rm --name dev ./pi  -e UNSLOTH_API_KEY -e GITHUB_PAT -e RADIUS_API_KEY -e KAGI_API_KEY

create: (validate "pi")
    @bento policy allow network --sandbox sandbox-pi localhost:8888
    bento run --name sandbox-pi ./pi  -e UNSLOTH_API_KEY -e GITHUB_PAT -e RADIUS_API_KEY -e KAGI_API_KEY
