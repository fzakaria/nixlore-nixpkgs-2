From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Sun, 23 Aug 2020 15:40:01 +0000
Message-ID: <93305.c678789268@nixpkgs.nixlore.dev>
In-Reply-To: <93305@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#issuecomment-678789268
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And here I was thinking it would be really nice to **not** have this in `20.09` so it has more time to bake in `unstable` giving more people a chance to see if this breaks anything in various configurations... but `systemd` sandboxing on software that wasn't designed in the age of `systemd` dominance (and no support from upstream) always makes me nervous :man_shrugging:
