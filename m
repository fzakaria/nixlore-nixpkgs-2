From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yggdrasil: want/before systemd's network.target
Date: Wed, 27 Jul 2022 21:32:55 +0000
Message-ID: <183126.c1197391653@nixpkgs.nixlore.dev>
In-Reply-To: <183126@nixpkgs.nixlore.dev>
References: <183126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183126#issuecomment-1197391653
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the service isn't wanted by any units it won't start on boot... Also I don't know anything about yggdrasil, I only touched that file in a treewide doc PR.

ping @oaksoaj
