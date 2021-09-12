From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promtail: Allow write access to positions file if not in CacheDirectory
Date: Sun, 12 Sep 2021 16:18:29 +0000
Message-ID: <135751.c917665853@nixpkgs.nixlore.dev>
In-Reply-To: <135751@nixpkgs.nixlore.dev>
References: <135751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135751#issuecomment-917665853
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this patch fixes the problem on 21.05 as well, so I'll backport it.
