From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: 3.4.7 -> 3.4.15
Date: Thu, 22 Oct 2026 17:24:21 +0000
Message-ID: <563502.c6346925442@nixpkgs.nixlore.dev>
In-Reply-To: <563502@nixpkgs.nixlore.dev>
References: <563502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563502#issuecomment-6346925442
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022172421.S-2RETKdd_whL2cgXmotkGoKNqfeQjUSG3v3eRM5Z9k@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563502`
Commit: [`84ea0f0af24829a78621ba6ce42bf3f9c99926ba`](https://github.com/NixOS/nixpkgs/commit/84ea0f0af24829a78621ba6ce42bf3f9c99926ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84ea0f0af24829a78621ba6ce42bf3f9c99926ba..pull/563502/head))
Merge: [`caa33d1438806a0994af56256a694325fb566e52`](https://github.com/NixOS/nixpkgs/commit/caa33d1438806a0994af56256a694325fb566e52)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39815731634/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rx3q6axj5hrysrfhb1b6z7piygxkcbpv-notesnook-3.4.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d16n8jgcxg60bl4fi7l87k27aqfxbm8q-notesnook-3.4.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zw1bm736y10nmahc3fq5c534v0jdy61g-notesnook-3.4.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- notesnook

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- notesnook

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- notesnook
