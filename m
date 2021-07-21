From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cwltool: init at 3.1.20210628163208
Date: Wed, 21 Jul 2021 07:38:10 +0000
Message-ID: <130903.c883964085@nixpkgs.nixlore.dev>
In-Reply-To: <130903@nixpkgs.nixlore.dev>
References: <130903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130903#issuecomment-883964085
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130903` at 5ba30bbe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- cwltool
- python38Packages.bagit
- python38Packages.schema-salad
- python38Packages.shellescape
- python39Packages.bagit
- python39Packages.schema-salad
- python39Packages.shellescape

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/shellescape/default.nix:18:0:
```
   |
18 |     description = "Shell escape a string to safely use it as a token in a shell command (backport of Python shlex.quote)";
   | ^
```
--------

Result of `nixpkgs-review pr 130903` at ff05227d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- cwltool
- python38Packages.bagit
- python38Packages.schema-salad
- python38Packages.shellescape
- python39Packages.bagit
- python39Packages.schema-salad
- python39Packages.shellescape
