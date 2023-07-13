From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/ananicy: add extraTypes, extraCgroups
Date: Thu, 13 Jul 2023 23:00:17 +0000
Message-ID: <242309.c1635033196@nixpkgs.nixlore.dev>
In-Reply-To: <242309@nixpkgs.nixlore.dev>
References: <242309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242309#issuecomment-1635033196
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Then you could also have an extraPackages options behaving a bit like what hardware.opengl does, which can be used to add packages implementing ananicy rules.
You could then buildEnv something from each derivation's /etc/ananicy.d.

i don't feel a need to that right now so later
