From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 12 Oct 2021 18:47:49 +0000
Message-ID: <140076.c941288390@nixpkgs.nixlore.dev>
In-Reply-To: <140076@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#issuecomment-941288390
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > to test the module [nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Modules](https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Modules)
> 
> I agree that it would be a great idea to add some testing to this brittle module. Wouldn't it be better to introduce this module testing as a separate PR? It seems to be like quite a job to test this module properly and would delay this PR which fixes major issues. I pretty much exhausted the time I can spend on open source contributions at this time.

the wiki page shows how a user can test a module (which it seems that you did), not how to write automatic tests for it
