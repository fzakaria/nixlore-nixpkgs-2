From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] joystickwake: init at 0.2.4
Date: Fri, 25 Jun 2021 02:39:10 +0000
Message-ID: <128019.c868157767@nixpkgs.nixlore.dev>
In-Reply-To: <128019@nixpkgs.nixlore.dev>
References: <128019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128019#issuecomment-868157767
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128019` at 44342ea8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- joystickwake

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/games/joystickwake/default.nix:16:0:
```
   |
16 |     description = "A joystick-aware screen waker";
   | ^
```
--------

Result of `nixpkgs-review pr 128019` at 44342ea8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- joystickwake

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/games/joystickwake/default.nix:16:0:
```
   |
16 |     description = "A joystick-aware screen waker";
   | ^
```
