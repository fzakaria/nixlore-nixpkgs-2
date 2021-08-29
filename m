From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_4: 4.1.0 -> 4.2.1
Date: Sun, 29 Aug 2021 07:04:49 +0000
Message-ID: <136004.c907741181@nixpkgs.nixlore.dev>
In-Reply-To: <136004@nixpkgs.nixlore.dev>
References: <136004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136004#issuecomment-907741181
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136004` at 46f0f0ed run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bazel_4

  20 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env bash' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/shell/Command.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/shell/Command.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/shell/Command.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env bash' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/sandbox/LinuxSandboxedSpawnRunner.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env bash' doesn't match anything in file 'src/main/java/com/google/devtools/build/docgen/templates/be/make-variables.vm'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/shell/Command.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/sandbox/DarwinSandboxedSpawnRunner.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env python' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/sandbox/DarwinSandboxedSpawnRunner.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/sandbox/LinuxSandboxedSpawnRunner.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env bash' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/analysis/ShToolchain.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file 'src/main/java/com/google/devtools/build/docgen/templates/be/make-variables.vm'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook postInstall`.

Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:588:3:
```
    |
588 |   installPhase = ''
    |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env python' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/sandbox/LinuxSandboxedSpawnRunner.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'src/main/java/com/google/devtools/build/docgen/templates/be/make-variables.vm'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/true' doesn't match anything in file 'src/main/java/com/google/devtools/build/docgen/templates/be/make-variables.vm'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/sandbox/LinuxSandboxedSpawnRunner.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env python' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/shell/Command.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env python' doesn't match anything in file 'src/main/java/com/google/devtools/build/docgen/templates/be/make-variables.vm'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/sandbox/DarwinSandboxedSpawnRunner.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env bash' doesn't match anything in file 'src/main/java/com/google/devtools/build/lib/sandbox/DarwinSandboxedSpawnRunner.java'
Near pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:178:0:
```
    |
178 |     description = "Build tool that builds code quickly and reliably";
    | ^
```
