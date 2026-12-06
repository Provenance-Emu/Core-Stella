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

1. Update the submodule and `engine.json` together. Review the upstream build
   definitions and update the source list and headers as needed.
2. Run **Package XCFramework** on the source revision. The workflow builds and
   links a consumer for every listed architecture and runs a macOS SwiftPM
   consumer. Download the `xcframework` workflow artifact.
3. Update the versioned URL and checksum in `Package.swift`, commit, and push
   a new version tag. Use the exact ZIP from the verified build.
4. From the package checkout, run the shared
   `scripts/publish-binary.sh Provenance-Emu/Core-Stella TAG ARTIFACT_DIRECTORY`
   from [Core-Stella](https://github.com/Provenance-Emu/Core-Stella). It checks
   the manifest and checksum, attaches the files to a draft, and publishes
   with GitHub immutable releases enabled.

Consumers can report the exact engine revision from the GitHub release notes.

## Shared tooling

Other `Core-*` repositories call `.github/workflows/build-core.yml` and the
scripts here at a pinned commit. `engine.json` may also set
`header_rewrites`: for an installed header, a list of `[old, new]` string
replacements applied after copying. Use it when flattening headers breaks an
include path that pointed into the engine's tree. The build fails if a
replacement no longer matches.
