From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zookeeper: 3.4.12 -> 3.6.2 & assorted changes
Date: Wed, 09 Dec 2020 20:29:50 +0000
Message-ID: <104889.r548581425@nixpkgs.nixlore.dev>
In-Reply-To: <104889@nixpkgs.nixlore.dev>
References: <104889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104889#pullrequestreview-548581425
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Thank you for the contributions, and welcome to the NixOS project!

- Source are legit, and other changes to derivations look ok
- Did some basic `zkCli.sh` tests of the zookeeper nixos module in a nixos-shell
- `perlPackages.NetZooKeeper` is OK

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
