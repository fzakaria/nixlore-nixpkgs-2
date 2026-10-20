From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.70.0 -> 1.72.1
Date: Tue, 20 Oct 2026 03:41:18 +0000
Message-ID: <575038.c6282795359@nixpkgs.nixlore.dev>
In-Reply-To: <575038@nixpkgs.nixlore.dev>
References: <575038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575038#issuecomment-6282795359
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020034118.Jf-mMTnSkKKR88WH94XzrtaiMocjVSWoknBY3u68320@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575038`
Commit: [`fe656a2873f2b7cedd4b8813ff54832f91f5ffcb`](https://github.com/NixOS/nixpkgs/commit/fe656a2873f2b7cedd4b8813ff54832f91f5ffcb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe656a2873f2b7cedd4b8813ff54832f91f5ffcb..pull/575038/head))
Merge: [`560675a2bf1240bf097e07dbdaff5ea3a82a64ad`](https://github.com/NixOS/nixpkgs/commit/560675a2bf1240bf097e07dbdaff5ea3a82a64ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39365095275/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5q77qz519z1nwc1r9ka46bmc4l4yq146-hcloud-1.70.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s2sbfp7bkz2gcqmqirjvfi2wfsjybksq-hcloud-1.70.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/amiajn1gx77z8kpbknf6g57m63y5kfji-hcloud-1.70.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hcloud

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hcloud

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hcloud
