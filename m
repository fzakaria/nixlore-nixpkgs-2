From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre20210317_8a5203d -> pre20210324_d1cb956
Date: Wed, 24 Mar 2021 14:56:45 +0000
Message-ID: <117471.c805889662@nixpkgs.nixlore.dev>
In-Reply-To: <117471@nixpkgs.nixlore.dev>
References: <117471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117471#issuecomment-805889662
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117471` at 518d950b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- hydra-unstable
- nix-direnv
- nix-update
- nixFlakes (nixUnstable)
- nixpkgs-review

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:204:16:
```
    |
204 |     patches = [(
    |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:67:17:
```
   |
67 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
--------

Result of `nixpkgs-review pr 117471` at 518d950b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- hydra-unstable
- nix-direnv
- nix-update
- nixFlakes (nixUnstable)
- nixpkgs-review

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:204:16:
```
    |
204 |     patches = [(
    |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:67:17:
```
   |
67 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
