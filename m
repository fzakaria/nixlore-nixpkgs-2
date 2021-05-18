From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devede: ffmpeg_3 -> ffmpeg
Date: Tue, 18 May 2021 08:39:21 +0000
Message-ID: <123465.c842976073@nixpkgs.nixlore.dev>
In-Reply-To: <123465@nixpkgs.nixlore.dev>
References: <123465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123465#issuecomment-842976073
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123465` at 9e4e445d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- devede
- tests.trivial

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/video/devede/default.nix:48:0:
```
   |
48 |     description = "DVD Creator for Linux";
   | ^
```
