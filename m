From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.karton-mwdb-reporter: init at 1.0.0
Date: Thu, 15 Apr 2021 23:09:13 +0000
Message-ID: <119581.c820786533@nixpkgs.nixlore.dev>
In-Reply-To: <119581@nixpkgs.nixlore.dev>
References: <119581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119581#issuecomment-820786533
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119581` at 06c63c21 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.beautifultable
- python38Packages.karton-mwdb-reporter
- python38Packages.mwdblib
- python39Packages.beautifultable
- python39Packages.karton-mwdb-reporter
- python39Packages.mwdblib

  2 suggestions:

- warning: unused-argument

Unused argument: `chardet`.
Near pkgs/development/python-modules/karton-mwdb-reporter/default.nix:3:3:
```
  |
3 | , chardet
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/karton-mwdb-reporter/default.nix:7:3:
```
  |
7 | , python
  |   ^
```
--------

Result of `nixpkgs-review pr 119581` at 06c63c21 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.beautifultable
- python38Packages.karton-mwdb-reporter
- python38Packages.mwdblib
- python39Packages.beautifultable
- python39Packages.karton-mwdb-reporter
- python39Packages.mwdblib

  2 suggestions:

- warning: unused-argument

Unused argument: `chardet`.
Near pkgs/development/python-modules/karton-mwdb-reporter/default.nix:3:3:
```
  |
3 | , chardet
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/karton-mwdb-reporter/default.nix:7:3:
```
  |
7 | , python
  |   ^
```
