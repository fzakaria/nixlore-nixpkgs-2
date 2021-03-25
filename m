From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykodi: init at 0.2.3
Date: Thu, 25 Mar 2021 22:28:32 +0000
Message-ID: <117616.c807623916@nixpkgs.nixlore.dev>
In-Reply-To: <117616@nixpkgs.nixlore.dev>
References: <117616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117616#issuecomment-807623916
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117616` at b632f829 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pykodi
- python39Packages.pykodi

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pykodi/default.nix:17:0:
```
   |
17 |     description = "An async python interface for Kodi over JSON-RPC";
   | ^
```
