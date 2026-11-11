From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datagrip: 2026.3.0.1 -> 2026.3.1
Date: Wed, 11 Nov 2026 12:28:29 +0000
Message-ID: <585980.c6795815914@nixpkgs.nixlore.dev>
In-Reply-To: <585980@nixpkgs.nixlore.dev>
References: <585980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585980#issuecomment-6795815914
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111122829.CAXO1o0i5Xjn7Jd2C0BnauZcDBQBjfhaCW9R62R--PY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585980`
Commit: [`b5e958797d4d7377eae9c13125ade45b0a71259e`](https://github.com/NixOS/nixpkgs/commit/b5e958797d4d7377eae9c13125ade45b0a71259e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5e958797d4d7377eae9c13125ade45b0a71259e..pull/585980/head))
Merge: [`4b0f20a6c5dff18fb5c44d7d776ed5c55f4ae709`](https://github.com/NixOS/nixpkgs/commit/4b0f20a6c5dff18fb5c44d7d776ed5c55f4ae709)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43019273736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7051idw4qmv63qd7l8akzargpaf865aw-datagrip-2026.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gcxgcyh6vn3134mxq2xmnfj03zpxbkyp-datagrip-2026.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xxbhqakfd9n94m4rvjza7csjan2fn7s1-datagrip-2026.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- datagrip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- datagrip

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- datagrip
