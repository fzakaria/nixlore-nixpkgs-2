From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stretchly: 1.5.0 -> 1.6.0
Date: Fri, 16 Apr 2021 18:36:03 +0000
Message-ID: <119646.c821437509@nixpkgs.nixlore.dev>
In-Reply-To: <119646@nixpkgs.nixlore.dev>
References: <119646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119646#issuecomment-821437509
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119646` at d9f52be7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stretchly

  1 suggestion:

- warning: unused-argument

Unused argument: `jq`.
Near pkgs/applications/misc/stretchly/default.nix:8:3:
```
  |
8 | , jq
  |   ^
```
--------

Result of `nixpkgs-review pr 119646` at d9f52be7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stretchly

  1 suggestion:

- warning: unused-argument

Unused argument: `jq`.
Near pkgs/applications/misc/stretchly/default.nix:8:3:
```
  |
8 | , jq
  |   ^
```
