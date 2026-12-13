From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grist-core: pass every yarnInstallFlags element to yarn install
Date: Sun, 13 Dec 2026 09:41:16 +0000
Message-ID: <601686.c7669928211@nixpkgs.nixlore.dev>
In-Reply-To: <601686@nixpkgs.nixlore.dev>
References: <601686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601686#issuecomment-7669928211
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601686`
Commit: [`1c60a296f6bd20a44a22219da20b75689af70591`](https://github.com/NixOS/nixpkgs/commit/1c60a296f6bd20a44a22219da20b75689af70591) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c60a296f6bd20a44a22219da20b75689af70591..pull/601686/head))
Merge: [`0af36cf04fd87a9787498f4964ba9254666fd498`](https://github.com/NixOS/nixpkgs/commit/0af36cf04fd87a9787498f4964ba9254666fd498)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49093605473/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qz2llkcvbx39q428y4pxv66cpfvmn1m-grist-core-1.7.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rgb9awcd3wns79kzzsn7jj5l6rrv142n-grist-core-1.7.23
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grist-core

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grist-core
