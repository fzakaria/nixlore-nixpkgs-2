From: "AdsonCicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elementary web does not render websites
Date: Mon, 29 Aug 2022 10:31:17 +0000
Message-ID: <152612.c1230101106@nixpkgs.nixlore.dev>
In-Reply-To: <152612@nixpkgs.nixlore.dev>
References: <152612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152612#issuecomment-1230101106
X-GitHub-Login: AdsonCicilioti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The workaround does work, so it seem to be related.
> 
> Tested with: `env WEBKIT_DISABLE_COMPOSITING_MODE=1 epiphany --new-window`
> 
> I'm using an Nvidia GTX 1050 Ti right now.

This is a beautiful workaround that, despite displaying the web pages, everything is extremely busy: scrolling pages, css animations, etc.
