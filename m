From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsv: 0.9-1 -> 3.0
Date: Thu, 29 Sep 2022 21:58:01 +0000
Message-ID: <193491.c1262857713@nixpkgs.nixlore.dev>
In-Reply-To: <193491@nixpkgs.nixlore.dev>
References: <193491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193491#issuecomment-1262857713
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.9 version was very unresponsive and I had (one time) a hard crash, when I was running it from a nixpkgs clone as the root directory (which is quite hefty of course). But I tried again just now and it seems better (still stuttery animation, but no freezes); I don't know what's different from before. I now definitely see your point on the missing menus etc. though.
The upstream transition to GTK3 is quite recent, so maybe quality will improve further still; I might file an issue or two if I find the time.
