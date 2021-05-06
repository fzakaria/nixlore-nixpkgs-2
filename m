From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slixmpp: 1.7.0 -> 1.7.1
Date: Thu, 06 May 2021 19:34:03 +0000
Message-ID: <121945.c833804602@nixpkgs.nixlore.dev>
In-Reply-To: <121945@nixpkgs.nixlore.dev>
References: <121945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121945#issuecomment-833804602
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121945` at b83dd05f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- moodle-dl
- poezio (python38Packages.poezio)
- prometheus-xmpp-alerts
- python38Packages.aioharmony
- python38Packages.slixmpp
- python39Packages.aioharmony
- python39Packages.poezio
- python39Packages.slixmpp

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/slixmpp/default.nix:26:5:
```
   |
26 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 121945` at b83dd05f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- moodle-dl
- poezio (python38Packages.poezio)
- prometheus-xmpp-alerts
- python38Packages.aioharmony
- python38Packages.slixmpp
- python39Packages.aioharmony
- python39Packages.poezio
- python39Packages.slixmpp

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/slixmpp/default.nix:26:5:
```
   |
26 |     (substituteAll {
   |     ^
```
