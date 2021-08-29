From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytmdl: 2021.06.26 -> 2021.08.01
Date: Sun, 29 Aug 2021 07:39:52 +0000
Message-ID: <136082.c907745719@nixpkgs.nixlore.dev>
In-Reply-To: <136082@nixpkgs.nixlore.dev>
References: <136082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136082#issuecomment-907745719
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136082` at da21ff7a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.youtube-search-python
- python39Packages.youtube-search-python
- ytmdl

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/youtube-search-python/default.nix:19:0:
```
   |
19 |     description = "Search for YouTube videos, channels & playlists & get video information using link WITHOUT YouTube Data API v3";
   | ^
```
--------

Result of `nixpkgs-review pr 136082` at da21ff7a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.youtube-search-python
- python39Packages.youtube-search-python
- ytmdl

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/youtube-search-python/default.nix:19:0:
```
   |
19 |     description = "Search for YouTube videos, channels & playlists & get video information using link WITHOUT YouTube Data API v3";
   | ^
```
