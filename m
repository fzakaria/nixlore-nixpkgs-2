From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel: 8.1.0 -> 8.2.0
Date: Tue, 17 Nov 2026 01:47:52 +0000
Message-ID: <588792.c6935341794@nixpkgs.nixlore.dev>
In-Reply-To: <588792@nixpkgs.nixlore.dev>
References: <588792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588792#issuecomment-6935341794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117014752.6yO8bwusU3ksGgLGPHy53LFoybpcVTFgjQgksM30E_8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588792`
Commit: [`91d3d4abef9ecca2e354446742a735ed1fa81eca`](https://github.com/NixOS/nixpkgs/commit/91d3d4abef9ecca2e354446742a735ed1fa81eca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91d3d4abef9ecca2e354446742a735ed1fa81eca..pull/588792/head))
Merge: [`32dff2a6e0cc61651fc255106fb6548675465483`](https://github.com/NixOS/nixpkgs/commit/32dff2a6e0cc61651fc255106fb6548675465483)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43978674073/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7fyzxj3hvk3gqczrv3xs58zcwhhxz5d-sdrangel-8.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wfr2dk7h5sd2x5x2wsr07swryi28d2jr-sdrangel-8.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qsh2ya4lpn31lffx3ky8ihjx8czjvrvf-sdrangel-8.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sdrangel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sdrangel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sdrangel
