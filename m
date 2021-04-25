From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semiphemeral: init at 0.6
Date: Sun, 25 Apr 2021 19:05:22 +0000
Message-ID: <120619.c826373608@nixpkgs.nixlore.dev>
In-Reply-To: <120619@nixpkgs.nixlore.dev>
References: <120619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120619#issuecomment-826373608
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120619` at 34ebeb4f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.semiphemeral
- python39Packages.semiphemeral

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/semiphemeral/default.nix:26:0:
```
   |
26 |     description = "Automatically delete your old tweets, except for the ones you want to keep";
   | ^
```
--------

Result of `nixpkgs-review pr 120619` at 34ebeb4f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.semiphemeral
- python39Packages.semiphemeral

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/semiphemeral/default.nix:26:0:
```
   |
26 |     description = "Automatically delete your old tweets, except for the ones you want to keep";
   | ^
```
