From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron apps: fix wayland window decorations
Date: Fri, 23 Sep 2022 19:52:26 +0000
Message-ID: <192659.c1256614975@nixpkgs.nixlore.dev>
In-Reply-To: <192659@nixpkgs.nixlore.dev>
References: <192659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192659#issuecomment-1256614975
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't need to ping them, ofborg does that already.

Ok!

> --enable-features=UseOzonePlatform,WaylandWindowDecorations

I tried and it does work, I'm not sure `UseOzonePlatform` is really needed though
