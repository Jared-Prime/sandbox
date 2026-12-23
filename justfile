install:
    @brew tap pelotech/tap && brew trust pelotech/tap
    @brew install pelotech/tap/smolbento
    @echo "  https://unsloth.ai/docs/basics/api 👀"

pi-extras:
    @cd pi/opt/icc && ./download.sh

export UNSLOTH_API_KEY := `pass show unsloth | head -n 1`
export GITHUB_PAT := `pass show github-pat | head -n 1`

update:
    @brew update pelotech/tap/smolbento

validate name:
    bento kit validate ./{{name}}

[default]
pi: (pi-extras) (harness "pi")

opencode: (harness "opencode")

harness name: (validate name)
    # allow the sandbox to reach the unsloth server (port 8888) exposed on the host
    @bento policy allow network --sandbox {{name}} localhost:8888
    bento run --rm --name {{name}} ./{{name}}  -e UNSLOTH_API_KEY -e GITHUB_PAT

prune:
    @smolvm machine prune --name sbx-_builder
