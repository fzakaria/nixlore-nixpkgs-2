From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.taffybar: fix build
Date: Wed, 12 May 2021 11:36:43 +0000
Message-ID: <122705.c839700560@nixpkgs.nixlore.dev>
In-Reply-To: <122705@nixpkgs.nixlore.dev>
References: <122705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122705#issuecomment-839700560
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `taffybar` probably warrants a fix in master, we probably should add that to `mergeable` (we really need to expand the list tbh).

Does it? I knew that taffybar was broken. I even opened an issue. But taffybar does not have a maintainer. So I didn‘t care very much. Before we put stuff in mergeable we should find maintainers for those packages.

@rvl do you by any chance want to be a taffybar maintainer?

Cons: You get pinged when it breaks.
Pros: You get pinged when it breaks. And we know that someone cares about the package.

It’s nothing more than that. You are free to ignore the ping when it breaks.
