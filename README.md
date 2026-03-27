# OpenHealth iOS
SwiftUI EHR application for iOS.

## KMP Shared Module
Shared business logic is consumed from [openhealth-kmp](https://github.com/manasXP/openhealth-kmp) via Git submodule at `deps/shared-kmp/`.

```bash
# Initial clone (includes submodule)
git clone --recurse-submodules https://github.com/manasXP/openhealth-ios.git

# Or after cloning, initialize submodule
git submodule update --init --recursive

# Build XCFramework from submodule
make kmp
```
