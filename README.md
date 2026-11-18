# mulle-ai

**mulle-ai** is the extracted AI-focused command set from `mulle-project`.

| Command | Description |
| --- | --- |
| `mulle-ai` | Build a prompt from a file or stdin, with optional attachments, and send it to OpenRouter or local Ollama |
| `mulle-ai-api-toc` | Generate an AI-facing API table of contents |
| `mulle-ai-bash-completion` | Generate bash completion with AI assistance |
| `mulle-ai-commit` | Draft commit messages from staged changes |
| `mulle-ai-howto-bundle` | Generate AI-facing `asset/howto/<role>/<topic>/` bundles |
| `mulle-ai-howto-refresh` | Refresh or bootstrap many howto bundles for a library in one run |
| `mulle-ai-project-version` | Help bump project versions with AI guidance |
| `mulle-ai-untracked-files` | Sort untracked files into add, ignore, or graveyard actions |

## Install

```bash
sudo ./bin/installer /usr/local
```

## Demo

```bash
./test/reference-attach-large/run-local-gemma-demo.sh
```

## Howto generation

`mulle-ai-howto-bundle` is meant to generate **repository-specific addenda**,
not restate generic guidance already available from shared `mulle-sde` howtos,
shared base-library bundles, or command help. In practice that means:

- prefer local workflows, local pitfalls, local file references, and local API usage
- keep debugger/verifier/doc-writer output minimal when the repository adds no real local knowledge
- use manifests or explicit `--roles` for weaker-signal roles such as `doc-writer`
- open `index.md` with a concrete one-line teaser; its first characters become
  the TOC and subscription-list summary, so do not spend them on
  "Use this topic when..." framing
- choose keywords from the store-wide `mulle-howto show keywords` vocabulary
  first, and add only lowercase subject/domain tags rather than provenance,
  role, topic, or library names

`mulle-ai-howto-refresh` now defaults first-time bootstrap to:

```bash
coder verifier debugger
```

When that first-time bootstrap falls back to a project-name topic because no
manifest or existing bundle exists, the generated topic should act as an
umbrella bundle for the library. It should synthesize the dominant local coding
surfaces from README/TOC headings, public headers, demos, tests, and recurring
API families instead of collapsing to one narrow subsystem. The generator now
also passes observed public types and concrete repo paths for headers, demos,
and tests so the fallback bundle can cite real files and cover both
driver/controller APIs and target/object authoring rules.

`doc-writer` remains available through manifests or explicit `--roles`.
