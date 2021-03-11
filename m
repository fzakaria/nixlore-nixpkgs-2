From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipfshttpclient: 0.4.2.post1 -> 0.7.0, rename from ipfsapi
Date: Thu, 11 Mar 2021 20:49:20 +0000
Message-ID: <115984.c797039287@nixpkgs.nixlore.dev>
In-Reply-To: <115984@nixpkgs.nixlore.dev>
References: <115984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115984#issuecomment-797039287
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115984` at 20b4d704 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- python38Packages.ipfshttpclient <https://gist.github.com/a5936679a1490aa591def1e2c869da86>

  1 suggestion:

- warning: unused-argument

Unused argument: `python3`.
Near pkgs/development/python-modules/ipfshttpclient/default.nix:5:3:
```
  |
5 | , python3
  |   ^
```
--------

Result of `nixpkgs-review pr 115984` at 20b4d704 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- python38Packages.ipfshttpclient <https://gist.github.com/c1fbb128ccc4b6b5a86191c0b7c48b39>

  1 suggestion:

- warning: unused-argument

Unused argument: `python3`.
Near pkgs/development/python-modules/ipfshttpclient/default.nix:5:3:
```
  |
5 | , python3
  |   ^
```
