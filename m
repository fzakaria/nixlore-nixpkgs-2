From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov: init at 0.13.0
Date: Wed, 04 Jan 2023 15:08:05 +0000
Message-ID: <209034.c1371047693@nixpkgs.nixlore.dev>
In-Reply-To: <209034@nixpkgs.nixlore.dev>
References: <209034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209034#issuecomment-1371047693
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it rebased @farcaller ? This does not eval because of the separate maintainer PR.
> 
> I think the proper way to land it is to get #209035 merged first and then rebase against master, no? Because otherwise [da5b631](https://github.com/NixOS/nixpkgs/commit/da5b6312bf1fc5984e765aafe43a484119094a44) leaks into this branch, making the other PR obsolete. I'm fine with either option and would love an advice as it's my first major package contribution to nixpkgs.

It's now merged ;)
