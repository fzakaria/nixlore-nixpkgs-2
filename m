From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tqsl: 2.8.6 -> 2.8.8
Date: Fri, 30 Oct 2026 05:28:23 +0000
Message-ID: <580318.c6515727309@nixpkgs.nixlore.dev>
In-Reply-To: <580318@nixpkgs.nixlore.dev>
References: <580318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580318#issuecomment-6515727309
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030052823.y65uejXowFT6PSKqIATkLnVGxy3bALHvWXvdU23K0p4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580318`
Commit: [`f7ae9aa0f6626443a67ccc6a1d44eb316125ee5f`](https://github.com/NixOS/nixpkgs/commit/f7ae9aa0f6626443a67ccc6a1d44eb316125ee5f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7ae9aa0f6626443a67ccc6a1d44eb316125ee5f..pull/580318/head))
Merge: [`b1a91c23e939fd27a69a44a10fcc4147a9191750`](https://github.com/NixOS/nixpkgs/commit/b1a91c23e939fd27a69a44a10fcc4147a9191750)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41008359393/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9888hzmg62hp6w7xivq2pn1np91k5bq9-tqsl-2.8.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4p6z7hvh23g9l7f09vi2n2n1cdfffm1c-tqsl-2.8.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tqsl (trustedqsl)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tqsl (trustedqsl)
