From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cairocffi: 1.1.0 -> 1.2.0
Date: Mon, 08 Mar 2021 01:28:15 +0000
Message-ID: <115305.c792401563@nixpkgs.nixlore.dev>
In-Reply-To: <115305@nixpkgs.nixlore.dev>
References: <115305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115305#issuecomment-792401563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A python27Packages.cairocffi
error: undefined variable 'numpy' at .cache/nixpkgs-review/pr-115305-1/nixpkgs/pkgs/development/python-modules/cairocffi/generic.nix:26:19
(use '--show-trace' to show detailed location information)
```
