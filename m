From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.70.0 -> 1.72.1
Date: Fri, 30 Oct 2026 15:27:21 +0000
Message-ID: <575038.c6526494343@nixpkgs.nixlore.dev>
In-Reply-To: <575038@nixpkgs.nixlore.dev>
References: <575038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575038#issuecomment-6526494343
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030152721.ozxue-H9VE1wFEgLCh88HFAXsFOMmAG6q3hpwt6FZc0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575038`
Commit: [`e998f91d153a1d8d5fc284d809c64155831619ff`](https://github.com/NixOS/nixpkgs/commit/e998f91d153a1d8d5fc284d809c64155831619ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e998f91d153a1d8d5fc284d809c64155831619ff..pull/575038/head))
Merge: [`5194571e816fee78fb2c490c68be157d12bc0ab2`](https://github.com/NixOS/nixpkgs/commit/5194571e816fee78fb2c490c68be157d12bc0ab2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41079832956/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ldgckr0a1cn05mn4d576269g82q5y0r-hcloud-1.70.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0x392cjlpbi7i49n5rh7gxmk54y69s7h-hcloud-1.70.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b2hiayf2c7m0ms6l0pf2wcr7c30a9rcp-hcloud-1.70.2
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
