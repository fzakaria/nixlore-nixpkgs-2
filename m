From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytenable: init at 1.2.8
Date: Sun, 28 Mar 2021 18:35:45 +0000
Message-ID: <117898.c808939295@nixpkgs.nixlore.dev>
In-Reply-To: <117898@nixpkgs.nixlore.dev>
References: <117898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117898#issuecomment-808939295
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117898` at 3cd07b42 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python38Packages.pytenable
- python38Packages.python-box
- python38Packages.requests-pkcs12
- python38Packages.restfly
- python39Packages.pytenable
- python39Packages.python-box
- python39Packages.requests-pkcs12
- python39Packages.restfly

  1 suggestion:

- warning: unused-argument

Unused argument: `arrow`.
Near pkgs/development/python-modules/requests-pkcs12/default.nix:2:3:
```
  |
2 | , arrow
  |   ^
```
--------

Result of `nixpkgs-review pr 117898` at 3cd07b42 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python38Packages.pytenable
- python38Packages.python-box
- python38Packages.requests-pkcs12
- python38Packages.restfly
- python39Packages.pytenable
- python39Packages.python-box
- python39Packages.requests-pkcs12
- python39Packages.restfly

  1 suggestion:

- warning: unused-argument

Unused argument: `arrow`.
Near pkgs/development/python-modules/requests-pkcs12/default.nix:2:3:
```
  |
2 | , arrow
  |   ^
```
