From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.simple-salesforce: 1.11.3 -> 1.11.4
Date: Fri, 24 Sep 2021 00:31:22 +0000
Message-ID: <139251.c926258718@nixpkgs.nixlore.dev>
In-Reply-To: <139251@nixpkgs.nixlore.dev>
References: <139251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139251#issuecomment-926258718
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139251` at 25c00b83 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.simple-salesforce
- python39Packages.simple-salesforce

  2 suggestions:

- warning: unused-argument

Unused argument: `mock`.
Near pkgs/development/python-modules/simple-salesforce/default.nix:6:3:
```
  |
6 | , mock
  |   ^
```
- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/simple-salesforce/default.nix:7:3:
```
  |
7 | , isPy27
  |   ^
```
--------

Result of `nixpkgs-review pr 139251` at 25c00b83 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.simple-salesforce
- python39Packages.simple-salesforce

  2 suggestions:

- warning: unused-argument

Unused argument: `mock`.
Near pkgs/development/python-modules/simple-salesforce/default.nix:6:3:
```
  |
6 | , mock
  |   ^
```
- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/simple-salesforce/default.nix:7:3:
```
  |
7 | , isPy27
  |   ^
```
