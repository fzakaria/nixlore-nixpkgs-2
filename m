From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.phik: fix build
Date: Sat, 25 Sep 2021 09:39:27 +0000
Message-ID: <139396.c927095789@nixpkgs.nixlore.dev>
In-Reply-To: <139396@nixpkgs.nixlore.dev>
References: <139396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139396#issuecomment-927095789
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139396` at 3fbb3a13 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.phik
- python39Packages.phik

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/phik/default.nix:60:0:
```
   |
60 |     description = "Phi_K correlation analyzer library";
   | ^
```
