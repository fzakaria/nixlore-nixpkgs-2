From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: pass system argument to eval-config.nix
Date: Mon, 15 May 2023 22:08:37 +0000
Message-ID: <231473.c1548675853@nixpkgs.nixlore.dev>
In-Reply-To: <231473@nixpkgs.nixlore.dev>
References: <231473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231473#issuecomment-1548675853
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I've underestimated the impact of switching to modular system/platform config. I've evaluated all tests on Hydra, so I'm surprised that this happened. Anyway, sorry for messing up a bit here, and this looks like a good fix. :+1:
