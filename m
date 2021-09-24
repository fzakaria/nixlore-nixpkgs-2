From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-osc: init at 1.7.7
Date: Fri, 24 Sep 2021 00:30:42 +0000
Message-ID: <139252.c926258513@nixpkgs.nixlore.dev>
In-Reply-To: <139252@nixpkgs.nixlore.dev>
References: <139252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139252#issuecomment-926258513
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139252` at 36f42274 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.python-osc
- python39Packages.python-osc

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/python-osc/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
--------

Result of `nixpkgs-review pr 139252` at 36f42274 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.python-osc
- python39Packages.python-osc

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/python-osc/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
