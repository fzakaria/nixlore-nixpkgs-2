From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gamescope w/ steam (and steam-gamescope) don't work
Date: Mon, 18 Sep 2023 00:33:44 +0000
Message-ID: <255787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255787
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`steam` fails to launch properly when run under gamescope.

it works fine running naively under sway.

not sure if this is upstream issue or not, I have filed it upstream: https://github.com/ValveSoftware/gamescope/issues/951

I'm testing on `nixos-unstable` with the `3.12.5` merged locally: https://github.com/NixOS/nixpkgs/pull/255293

cc: @nrdxp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255787
