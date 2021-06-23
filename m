From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joystickwake: init at 0.2.4
Date: Wed, 23 Jun 2021 10:39:50 +0000
Message-ID: <127879.c866728342@nixpkgs.nixlore.dev>
In-Reply-To: <127879@nixpkgs.nixlore.dev>
References: <127879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127879#issuecomment-866728342
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127879` at 949844cf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- joystickwake

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/games/joystickwake/default.nix:20:0:
```
   |
20 |     description = "A joystick-aware screen waker";
   | ^
```
--------

Result of `nixpkgs-review pr 127879` at cbb5a3c9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- joystickwake

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/games/joystickwake/default.nix:18:0:
```
   |
18 |     description = "A joystick-aware screen waker";
   | ^
```
