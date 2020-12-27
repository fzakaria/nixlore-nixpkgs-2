From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: lego run when account is missing
Date: Sun, 27 Dec 2020 22:52:20 +0000
Message-ID: <101482.c751525285@nixpkgs.nixlore.dev>
In-Reply-To: <101482@nixpkgs.nixlore.dev>
References: <101482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101482#issuecomment-751525285
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it could be argued that has always been an issue so there's no harm in back porting it now. I'll let someone else cast the deciding vote.

@m1cr0man Please do backport it, I just found this to block me in the middle of a server migration, and I had to apply these patches to fix it.
