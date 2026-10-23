From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duo-unix: 2.2.3 -> 2.5.0
Date: Fri, 23 Oct 2026 06:19:28 +0000
Message-ID: <556591.c6358800651@nixpkgs.nixlore.dev>
In-Reply-To: <556591@nixpkgs.nixlore.dev>
References: <556591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556591#issuecomment-6358800651
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023061928.armk0qhrKLZ_M80YIWJmPTF88wSeZa3TCc6ITeh2wVA@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556591`
Commit: [`0c62978a40f4802912f565be850ff11eb65438b2`](https://github.com/NixOS/nixpkgs/commit/0c62978a40f4802912f565be850ff11eb65438b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c62978a40f4802912f565be850ff11eb65438b2..pull/556591/head))
Merge: [`6aee65055dc73cd93d966280d7c821235c648cc2`](https://github.com/NixOS/nixpkgs/commit/6aee65055dc73cd93d966280d7c821235c648cc2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39910423010/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5prm2z74rmj3894hr59i8lcpmbd4x0bf-duo-unix-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rhr8kcfbx3sqxlap4a5683y10f4av2mi-duo-unix-2.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- duo-unix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- duo-unix

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- duo-unix
