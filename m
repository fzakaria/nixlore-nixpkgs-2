From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.leanprover.lean4: 0.0.240 -> 0.0.246
Date: Tue, 24 Nov 2026 06:10:19 +0000
Message-ID: <592187.c7123657999@nixpkgs.nixlore.dev>
In-Reply-To: <592187@nixpkgs.nixlore.dev>
References: <592187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592187#issuecomment-7123657999
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124061019.-rZYwgj3n1_ORFw07jJRgNse9rykHCl-0XGI13efTdc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592187`
Commit: [`55ef334e2911c8915823e1eb5173ff11bd1ad1a6`](https://github.com/NixOS/nixpkgs/commit/55ef334e2911c8915823e1eb5173ff11bd1ad1a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55ef334e2911c8915823e1eb5173ff11bd1ad1a6..pull/592187/head))
Merge: [`c948edbc1202de5361f698a4adf15224828b9efc`](https://github.com/NixOS/nixpkgs/commit/c948edbc1202de5361f698a4adf15224828b9efc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45337100729/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k1z2zwsw5k7yygslx9i8msd8z5gjl8k0-vscode-extension-leanprover-lean4-0.0.242
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qmhz7lf7490smxcsii19a22bmcn1pnp9-vscode-extension-leanprover-lean4-0.0.242
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0rwq2dlcg5iz84c8kla2bqil4ipsm6vz-vscode-extension-leanprover-lean4-0.0.242
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.leanprover.lean4

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.leanprover.lean4

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.leanprover.lean4
