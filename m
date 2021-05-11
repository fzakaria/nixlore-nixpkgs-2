From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py-dmidecode: init at 0.1.0
Date: Tue, 11 May 2021 09:49:07 +0000
Message-ID: <122555.c838179347@nixpkgs.nixlore.dev>
In-Reply-To: <122555@nixpkgs.nixlore.dev>
References: <122555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122555#issuecomment-838179347
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122555` at 835af222 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.py-dmidecode
- python39Packages.py-dmidecode

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/py-dmidecode/default.nix:16:0:
```
   |
16 |     description = "Python library that parses the output of dmidecode";
   | ^
```
