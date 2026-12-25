# llvm-publications

The LLVM Project's publications as Swift types

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/llvm-publications", branch: "main")`
- `.product(name: "LLVM", package: "llvm-publications")`
- `.product(name: "LLVM Triple", package: "llvm-publications")`

## Products

- `LLVM` (library)
- `LLVM Triple` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### LLVM

- `LLVM` (enum)

### LLVM_Triple

- `LLVM.Triple` (struct)
- `LLVM.Triple.Architecture` (struct)
- `LLVM.Triple.Architecture.Error` (enum)
- `LLVM.Triple.Environment` (struct)
- `LLVM.Triple.Environment.Error` (enum)
- `LLVM.Triple.Error` (enum)
- `LLVM.Triple.OperatingSystem` (struct)
- `LLVM.Triple.OperatingSystem.Error` (enum)
- `LLVM.Triple.OperatingSystem.Version` (struct)
- `LLVM.Triple.OperatingSystem.Version.Error` (enum)
- `LLVM.Triple.Vendor` (struct)
- `LLVM.Triple.Vendor.Error` (enum)
