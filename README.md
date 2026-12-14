# Core-Stella

Static Stella engine for Apple platforms. Provenance's Swift and Objective-C
wrappers live in the Provenance repository.

Add `https://github.com/Provenance-Emu/Core-Stella.git` at version `0.1.1`
and depend on the `libstella` product.

| Platform | Minimum OS | Architectures |
| --- | --- | --- |
| iOS | 17 | arm64 device, arm64 and x86_64 simulator |
| tvOS | 17 | arm64 device, arm64 and x86_64 simulator |
| macOS | 14 | arm64 and x86_64 |
| Mac Catalyst | 17 | arm64 and x86_64 |
| visionOS | 1 | arm64 device and simulator |
| watchOS | 9.3 | arm64_32 device, arm64 and x86_64 simulator |

These are engine build targets. Provenance determines platform availability
for its wrappers and app separately.

Stella uses the pinned engine's existing floating-point parser fallback on visionOS and watchOS. Its watchOS build requires 9.3 for floating-point formatting.

## Build and release

The `stella` submodule pins the corresponding engine source.
`engine.json` records the commit, source allowlist, compiler flags and
exported headers. The XCFramework includes the engine license.
An engine with no upstream repository to pin (Provenance's own fork kept
in-tree) can instead be vendored in a tracked directory: name it in `engine` and
leave `revision` out. The manifest commit then pins it, and the release notes
name that commit.

1. Update the submodule and `engine.json` together. Review the upstream build
   definitions and update the source list and headers as needed.
2. Merge to `master`. **Package XCFramework** builds and links a consumer for
   every listed architecture and runs a macOS SwiftPM consumer, then releases
   that exact ZIP as the next patch version.

The release waits five minutes after the merge; a second merge in that time
cancels it and releases both together. A merge that changes only CI, docs or
`smoke/` releases nothing. For a minor or major version, run **Package
XCFramework** by hand with the tag (`vMAJOR.MINOR.PATCH`); later merges count
up from it. A core with no release yet needs this once.

The release commit points `Package.swift` at the new archive and carries the
tag. It sits on no branch, so `Package.swift` on `master` keeps naming an older
release; depend on a version tag, not on the branch.
The shared `publish-binary.sh` checks the manifest and checksum, attaches the
files to a draft, and publishes with GitHub immutable releases enabled.

Consumers can report the exact engine revision from the GitHub release notes.

## Shared tooling

Every `Core-*` repository, this one included, calls the reusable workflows and
scripts in [Provenance-Emu/.github](https://github.com/Provenance-Emu/.github)
(`.github/workflows/build-core.yml`, `release-core.yml`, `scripts/core/`) at a
pinned commit. `engine.json` may also set
`header_rewrites`: for an installed header, a list of `[old, new]` string
replacements applied after copying. Use it when flattening headers breaks an
include path that pointed into the engine's tree. The build fails if a
replacement no longer matches.

For an engine that mixes C and C++, set `compiler` to `clang` so each source
compiles as the language of its extension, and put language-only flags in
`c_flags` (for `.c` and `.m` files, unless `compiler` is `clang++`) and `cxx_flags` (for everything else).
`source_flags` maps a source file or directory to flags for the sources under it,
such as a subsystem's own include directories (`-I` paths are relative to the
repository, like `includes`, and are written `-Ipath`); each prefix must
match a source. A `prefix_header` is precompiled with `cxx_flags` for the
other C++ sources; Objective-C++ sources and sources under a `source_flags` key
include it as text, and C and Objective-C sources don't get it. An engine
whose exported headers are C++ sets `module_requires` to `["cplusplus"]`
(consumers that include the headers rather than import the module must
link the `link` libraries themselves, as the SwiftPM smoke check does; the
module map still lists them for consumers that import it, such as Swift with
C++ interop, but no smoke check imports a C++ engine's module, so those lines
are untested) and
`smoke` to an Objective-C++ consumer such as `smoke/main.mm`; `smoke`
defaults to `smoke/main.m`. `smoke_flags` (such as a `-std=` the exported
headers need) are passed when both smoke checks compile it; they run in
different directories, so put any header the smoke source needs beside it
rather than naming a path.
`module_headers` limits the module map to some installed headers (default:
all of them); the rest are installed for those headers to include, which suits
an engine whose headers can't each be compiled on their own.
`license` is one path or a list; a list (for an engine that bundles code under
other licenses) is joined into `LICENSE.txt` with each file's path as a heading,
and a merge that changes any of them releases.
