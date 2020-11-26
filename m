From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: systemd service hardening
Date: Thu, 26 Nov 2020 13:49:51 +0000
Message-ID: <104944.c734309070@nixpkgs.nixlore.dev>
In-Reply-To: <104944@nixpkgs.nixlore.dev>
References: <104944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104944#issuecomment-734309070
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you able to provide a patch to [upstream](https://git.tuxfamily.org/chrony/chrony.git/tree/examples/chronyd.service) with these changes? It would be nice to have upstream sign off on this unit. You get bonus points if upstream adopts your changes and we can stop providing our own `systemd` unit, instead including the upstream unit via `systemd.packages`.

Yeah that would be lovely indeed, I will try doing it in a spare moment. Let's park this pr for now then.
