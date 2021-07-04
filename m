From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris-unwrapped: 0.5.8.3 -> 0.5.8.4
Date: Sun, 04 Jul 2021 04:44:19 +0000
Message-ID: <129129.c873520837@nixpkgs.nixlore.dev>
In-Reply-To: <129129@nixpkgs.nixlore.dev>
References: <129129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129129#issuecomment-873520837
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129129` at afe5bef4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- lutris
- lutris-free
- lutris-unwrapped

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.002s’
Near pkgs/applications/misc/lutris/default.nix:128:0:
```
    |
128 |     description = "Open Source gaming platform for GNU/Linux";
    | ^
```
