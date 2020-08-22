From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sommelier: init at 2020-08-10-be4e16f
Date: Sat, 22 Aug 2020 12:53:59 +0000
Message-ID: <95874.c678637563@nixpkgs.nixlore.dev>
In-Reply-To: <95874@nixpkgs.nixlore.dev>
References: <95874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95874#issuecomment-678637563
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais I was testing it, and it works, but I think I had issue when
> running in master mode, it needed to have wayland device. I worked
> around this by overriding it to NULL. Also Google has updated sources
> to use stable xdg shell now, so it does not need patches anymore. I
> would also prefer for nixpkgs to package sommelier from "official"
> source.

Oh, cool!  That's good to know.  Not sure what you mean about "official"
source -- I fetch from Google Gitiles just as you do.
