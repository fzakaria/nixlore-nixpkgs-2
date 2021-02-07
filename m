From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: fix version in jsoncpp.pc
Date: Sun, 07 Feb 2021 20:29:35 +0000
Message-ID: <112313.c774755060@nixpkgs.nixlore.dev>
In-Reply-To: <112313@nixpkgs.nixlore.dev>
References: <112313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112313#issuecomment-774755060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112313` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

15 packages marked as broken and skipped:

- kodiPlugins.pvr-hdhomerun
- python37Packages.arviz
- python37Packages.graph_nets
- python37Packages.optuna
- python37Packages.pymc3
- python37Packages.rl-coach
- python38Packages.arviz
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python39Packages.graph_nets
- radiotray-ng
- sysdig
- waybar

  3 packages failed to build and already failed to build on hydra master:

- domoticz: log https://termbin.com/s80n <https://termbin.com/s80n>
- minetestclient_4: log https://termbin.com/r430 <https://termbin.com/r430>
- minetestserver_4: log https://termbin.com/m148 <https://termbin.com/m148>

3 packages built:

- jsoncpp
- minetest (minetestclient_5)
- minetestserver_5
