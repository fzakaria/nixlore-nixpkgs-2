From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black: Disable failing tests on Darwin
Date: Tue, 27 Jul 2021 08:47:37 +0000
Message-ID: <130785.c887330882@nixpkgs.nixlore.dev>
In-Reply-To: <130785@nixpkgs.nixlore.dev>
References: <130785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130785#issuecomment-887330882
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce the original issue:
```
# nix-build channel:nixpkgs-unstable -A python3Packages.black
/nix/store/7cmbqbckpi4y2j3m9zilan3h557q37yb-python3.9-black-21.7b0
```
