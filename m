From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: 3.4.7 -> 3.4.15
Date: Fri, 30 Oct 2026 18:55:50 +0000
Message-ID: <563502.c6531060396@nixpkgs.nixlore.dev>
In-Reply-To: <563502@nixpkgs.nixlore.dev>
References: <563502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563502#issuecomment-6531060396
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030185550.gHERRkp-pHz_YgJu7kB-5t-WBJmSdhWQ3jjpO59y87o@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 563502`
Commit: [`5001a452934249d48dbfa6db606482a1bc930ddc`](https://github.com/NixOS/nixpkgs/commit/5001a452934249d48dbfa6db606482a1bc930ddc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5001a452934249d48dbfa6db606482a1bc930ddc..pull/563502/head))
Merge: [`64874ef989078764914e94d231fccb2c92f964e0`](https://github.com/NixOS/nixpkgs/commit/64874ef989078764914e94d231fccb2c92f964e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41110413310/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nrga0dwi8n3dzlvhv16ab1j8zln240k7-notesnook-3.4.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xw27j7bpy82ny86yp6snjxlfpqdmklap-notesnook-3.4.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cy9hjvdf34lbr832zq129kabz9kcnpgf-notesnook-3.4.11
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
