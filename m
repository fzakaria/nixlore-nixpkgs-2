From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pymeteireann: init at 0.2
Date: Wed, 05 May 2021 22:57:09 +0000
Message-ID: <121853.c833101430@nixpkgs.nixlore.dev>
In-Reply-To: <121853@nixpkgs.nixlore.dev>
References: <121853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121853#issuecomment-833101430
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121853` at 9f79927c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pymeteireann
- python39Packages.pymeteireann

  1 suggestion:

- warning: unused-argument

Unused argument: `dicttoxml`.
Near pkgs/development/python-modules/pymeteireann/default.nix:5:3:
```
  |
5 | , dicttoxml
  |   ^
```
--------

Result of `nixpkgs-review pr 121853` at 9f79927c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pymeteireann
- python39Packages.pymeteireann

  1 suggestion:

- warning: unused-argument

Unused argument: `dicttoxml`.
Near pkgs/development/python-modules/pymeteireann/default.nix:5:3:
```
  |
5 | , dicttoxml
  |   ^
```
