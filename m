From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Fri, 09 Apr 2021 19:55:23 +0000
Message-ID: <118661.c816932810@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-816932810
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I imagine the new workflow to be applying that label opens up a new PR for a stable release. So then CI can kick in immediately and reviewing can be done.
>
> Does that make sense? There was no question so I'm not sure this conflicts with my suggestion (now that I've clarified that I'm for PRs also for backports, just need to find good automation).

Yes it does, that seems like a great idea to me!

Not sure if I'm just confused currently, but to me the OP reads like we *currently* have to file PRs for every single backport (as we don't have such a mechanism at the moment) which is something I don't really agree with for the reasons I stated above.
