From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission, transmission_4: set mainProgram and restore nixosTests
Date: Fri, 29 Sep 2023 21:33:16 +0000
Message-ID: <256866.c1741512426@nixpkgs.nixlore.dev>
In-Reply-To: <256866@nixpkgs.nixlore.dev>
References: <256866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256866#issuecomment-1741512426
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think it will be less confusing and inline with other distributions, to have 4 as default.
> 
> It might also delete people’s data unless they are aware of the bug and switch to `transmission_3` before running transmission.

Can't find in all other threads, have you tried 4.0.4 ? I just tried downloading a torrent using 3, wait for it to start seeding. upgrade to 4.0.4 and file is still seeding for me
