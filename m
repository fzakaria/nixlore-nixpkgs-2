From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea-actions-runner: settings option to configure daemon
Date: Fri, 14 Jul 2023 07:24:27 +0000
Message-ID: <243252.c1635418171@nixpkgs.nixlore.dev>
In-Reply-To: <243252@nixpkgs.nixlore.dev>
References: <243252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243252#issuecomment-1635418171
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: Do you use actually use Gitea/Forgejo Actions? Because I decided against it, for now, until it's more polished.

Since yesterday. Works well so far. Got even rid of docker! :) https://git.clan.lol/clan/clan-infra/src/branch/main/modules/web01/gitea/actions-runner.nix
I upgraded to the latest rc2 of gitea for other reason, not sure if this is a more polished version of what you used.
