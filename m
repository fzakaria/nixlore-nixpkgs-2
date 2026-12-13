From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: 5.9.1 -> 5.9.4
Date: Sun, 13 Dec 2026 14:39:12 +0000
Message-ID: <601873.c7674253059@nixpkgs.nixlore.dev>
In-Reply-To: <601873@nixpkgs.nixlore.dev>
References: <601873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601873#issuecomment-7674253059
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601873`
Commit: [`bcde028401a2286574611b11c401ebc773d7f012`](https://github.com/NixOS/nixpkgs/commit/bcde028401a2286574611b11c401ebc773d7f012) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcde028401a2286574611b11c401ebc773d7f012..pull/601873/head))
Merge: [`f6e57985923511083349abf3859926782723b8fa`](https://github.com/NixOS/nixpkgs/commit/f6e57985923511083349abf3859926782723b8fa)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/49121348223/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/bpd5gb3qi1c3v9mkjaqmmcz57ycy6rmj-gephgui-wry-5.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/nymkqf851aic5znjxhgnlcphvd78j0c0-gephgui-wry-5.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gephgui-wry

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gephgui-wry

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
