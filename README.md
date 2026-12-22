# iso-5962

Use this package when you need to read or write a software bill of materials in SPDX 2.2 JSON, the edition published as ISO/IEC 5962:2021.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/iso-5962", branch: "main")`
- `.product(name: "ISO 5962", package: "iso-5962")`
- `.product(name: "ISO 5962 License Expression", package: "iso-5962")`

## Products

- `ISO 5962` (library)
- `ISO 5962 License Expression` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ISO_5962

- `ISO.5962.Annotation` (struct)
- `ISO.5962.Annotation.Kind` (enum)
- `ISO.5962.Assertion` (enum)
- `ISO.5962.Checksum` (struct)
- `ISO.5962.Checksum.Algorithm` (enum)
- `ISO.5962.Creation` (struct)
- `ISO.5962.Creator` (enum)
- `ISO.5962.Document` (struct)
- `ISO.5962.Document.Reference` (struct)
- `ISO.5962.Error` (enum)
- `ISO.5962.File` (struct)
- `ISO.5962.File.Kind` (enum)
- `ISO.5962.Identifier` (struct)
- `ISO.5962.License` (struct)
- `ISO.5962.Package` (struct)
- `ISO.5962.Package.Analysis` (enum)
- `ISO.5962.Package.Reference` (struct)
- `ISO.5962.Package.Reference.Category` (enum)
- `ISO.5962.Package.Reference.Locator` (enum)
- `ISO.5962.Package.Verification` (struct)
- `ISO.5962.Relationship` (struct)
- `ISO.5962.Relationship.Kind` (enum)

### ISO_5962_License_Expression

- `ISO.5962` (enum)
- `ISO.5962.Expression` (enum)
- `ISO.5962.Expression.Error` (enum)
- `ISO.5962.Expression.Simple` (enum)

## Notice

One test file (`Tests/ISO 5962 JSON Tests/ISO.5962.Document.Test.Example.swift`) holds the SPDX 2.2 example document, word for word, from [spdx/spdx-spec](https://github.com/spdx/spdx-spec) v2.2.1 (`examples/SPDXJSONExample-v2.2.spdx.json`).

Those parts are under the Creative Commons Attribution 3.0 Unported licence:

```
Copyright © 2010 - 2020 Linux Foundation and its Contributors.

https://creativecommons.org/licenses/by/3.0/
```
