From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickup: 3.5.262 -> 3.5.452
Date: Fri, 30 Oct 2026 06:41:18 +0000
Message-ID: <571031.c6516679589@nixpkgs.nixlore.dev>
In-Reply-To: <571031@nixpkgs.nixlore.dev>
References: <571031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571031#issuecomment-6516679589
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030064118.pbFgU3-Yxw4vsRLZv48RkWw85x1wvDG_1xWR0bIBUi4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 571031`
Commit: [`e94f664ac434e5dea43eca3dc25534db77220f13`](https://github.com/NixOS/nixpkgs/commit/e94f664ac434e5dea43eca3dc25534db77220f13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e94f664ac434e5dea43eca3dc25534db77220f13..pull/571031/head))
Merge: [`1c1e9c1795c31efa269f83942ebc83b902e7d4e1`](https://github.com/NixOS/nixpkgs/commit/1c1e9c1795c31efa269f83942ebc83b902e7d4e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41014872841/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s80p8z7y5mg5crsmk9iznqr6gidpiifs-clickup-3.5.402
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clickup

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
