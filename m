From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs/development: switch to fetchFromGitHub part 1
Date: Sat, 30 Oct 2021 20:10:22 +0000
Message-ID: <143835.r793601585@nixpkgs.nixlore.dev>
In-Reply-To: <143835@nixpkgs.nixlore.dev>
References: <143835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143835#pullrequestreview-793601585
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 143835 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  1 package marked as broken and skipped:

- remarkjs    4 packages failed to build:

- python38Packages.pyside
- python38Packages.pysideTools
- python39Packages.pyside
- python39Packages.pysideTools    18 packages built:

- cl
- elixir_ls
- mopidy-spotify
- mopidy-spotify-tunigo
- plausible
- pleroma (pleroma-otp)
- python38Packages.pycangjie
- python38Packages.pyspotify
- python38Packages.sfepy
- python38Packages.upass
- python38Packages.usbtmc
- python39Packages.pycangjie
- python39Packages.pyspotify
- python39Packages.sfepy
- python39Packages.upass
- python39Packages.usbtmc
- rebar
- wings

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
