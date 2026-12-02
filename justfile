[default]
    opencode sandbox="opencode":
    @bento policy allow network --sandbox {{sandbox}} localhost:1234
    @bento run --rm --name {{sandbox}} ./opencode

prune name="sbx-_builder":
    @smolvm machine prune --name {{name}}
