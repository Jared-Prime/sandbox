---
name: poem
description: Convert a Markdown poem file into an Astro page component.
---

# poem

Convert one Markdown poem file into one Astro page component.
The result MUST be a valid `.astro` file written to disk.
The result MUST NOT be supplied via chat.

## Process

1. Read the source `.md` file. Do not modify or delete the source.
  - The source MUST have YAML frontmatter with `title` and `author` fields.
  - The source MUST have a single codefence with language `poem`; the source MUST NOT have any other data.
2. Write the target `.astro` file with the same basename as the source.
  - The target MUST import a layout. The layout path MAY be given as a placeholder if not specified.
  - The target MUST pass a `title` and an `author` to the layout; the `title` and `author` MUST match the YAML frontmatter.
  - The target MUST print every line inside the codefence wrapped with paragraph `<p> ... </p>` tags.
  - The target MUST treat empty lines as the start of a new `<div class="stanza"> ... </div>` node.
  - The target MUST print secondary headings `<h2> ... </h2>`; the secondary headings MUST NOT reside inside stanza nodes.

## Templates

You MAY read `references/template.source.md` and `references/template.target.md` as source and target templates, respectively.

## Examples

You MAY read `references/example.source.md` and `references/example.target.md` as source and target examples, respectively.
