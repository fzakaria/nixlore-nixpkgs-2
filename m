From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 1.20.0 -> 1.20.1
Date: Wed, 14 Apr 2021 14:56:51 +0000
Message-ID: <119424.c819584599@nixpkgs.nixlore.dev>
In-Reply-To: <119424@nixpkgs.nixlore.dev>
References: <119424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119424#issuecomment-819584599
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119424` at 29f1b952 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- buildah
- buildah-unwrapped

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/buildah/default.nix:29:5:
```
   |
29 |     ../../../applications/virtualization/podman/remove-unconfigured-runtime-warn.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 119424` at 29f1b952 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- buildah
- buildah-unwrapped

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/buildah/default.nix:29:5:
```
   |
29 |     ../../../applications/virtualization/podman/remove-unconfigured-runtime-warn.patch
   |     ^
```
