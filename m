From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-git-helper: 1.1.1 -> 1.1.2
Date: Fri, 24 Sep 2021 20:10:41 +0000
Message-ID: <139346.c926892188@nixpkgs.nixlore.dev>
In-Reply-To: <139346@nixpkgs.nixlore.dev>
References: <139346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139346#issuecomment-926892188
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139346` at 65605178 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pass-git-helper

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix:22:0:
```
   |
22 |     description = "A git credential helper interfacing with pass, the standard unix password manager";
   | ^
```
--------

Result of `nixpkgs-review pr 139346` at 65605178 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pass-git-helper

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix:22:0:
```
   |
22 |     description = "A git credential helper interfacing with pass, the standard unix password manager";
   | ^
```
