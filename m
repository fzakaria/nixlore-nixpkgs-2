From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: allow changing the name of `name`
Date: Tue, 28 Feb 2023 15:05:53 +0000
Message-ID: <218812.c1448347397@nixpkgs.nixlore.dev>
In-Reply-To: <218812@nixpkgs.nixlore.dev>
References: <218812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218812#issuecomment-1448347397
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this might have been a known issue, but couldn't find it. I certainly did not expect it to have been known [*for 9 years*](https://github.com/nix-community/home-manager/issues/3716#issuecomment-1448266142) 😅.

Since much better solutions are being discussed (`dependentAttrsOf`, `attrsWith`) and the issue seems to have a [workaround](https://github.com/nix-community/home-manager/issues/3716#issuecomment-1448324759) anyway, I think I'll close this.
