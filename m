From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] malcontent: 0.10.0 -> 0.10.1
Date: Fri, 30 Apr 2021 19:09:30 +0000
Message-ID: <121305.c830315051@nixpkgs.nixlore.dev>
In-Reply-To: <121305@nixpkgs.nixlore.dev>
References: <121305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121305#issuecomment-830315051
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121305` at 4dea68bb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- malcontent
- malcontent-ui

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/malcontent/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 121305` at 4dea68bb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- malcontent
- malcontent-ui
