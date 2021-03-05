From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: 426 -> 431
Date: Fri, 05 Mar 2021 07:04:15 +0000
Message-ID: <115164.c791204988@nixpkgs.nixlore.dev>
In-Reply-To: <115164@nixpkgs.nixlore.dev>
References: <115164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115164#issuecomment-791204988
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115164` at 7fc9d60f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hydrus <https://gist.github.com/c2b5db11b8f37e79865c70b59a03283d>

  1 suggestion:

- warning: unused-argument

Unused argument: `qt5`.
Near pkgs/applications/graphics/hydrus/default.nix:4:3:
```
  |
4 | , qt5
  |   ^
```
--------

Result of `nixpkgs-review pr 115164` at 7fc9d60f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hydrus <https://gist.github.com/db82648f92a763e9138eda229182d979>

  1 suggestion:

- warning: unused-argument

Unused argument: `qt5`.
Near pkgs/applications/graphics/hydrus/default.nix:4:3:
```
  |
4 | , qt5
  |   ^
```
