From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whistle: 2.10.14 -> 2.10.16
Date: Tue, 24 Nov 2026 06:14:34 +0000
Message-ID: <592165.c7123731426@nixpkgs.nixlore.dev>
In-Reply-To: <592165@nixpkgs.nixlore.dev>
References: <592165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592165#issuecomment-7123731426
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124061434.zgxKaI9eDwTJvO9j9aEQd97txUpe4q8gnfyVeB-JYFU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592165`
Commit: [`fe7a166f8ea45347b03b430ac9a90a29ef2f436f`](https://github.com/NixOS/nixpkgs/commit/fe7a166f8ea45347b03b430ac9a90a29ef2f436f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe7a166f8ea45347b03b430ac9a90a29ef2f436f..pull/592165/head))
Merge: [`b9a04380eec30aa58313e5e72419ec699858021b`](https://github.com/NixOS/nixpkgs/commit/b9a04380eec30aa58313e5e72419ec699858021b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45337652421/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y14ipwdawq6vkrmhx6baydj16gjmv4fq-whistle-2.10.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jsfsjj9262l62kzplilg8hxxxalhzwfr-whistle-2.10.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ih5kdsqrgj70bp6n478ldla4wh92m9p3-whistle-2.10.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- whistle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- whistle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- whistle
