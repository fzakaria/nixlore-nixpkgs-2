From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09 backport] tor-browser-bundle-bin: mark as broken
Date: Wed, 04 Nov 2020 07:43:55 +0000
Message-ID: <102628.c721567307@nixpkgs.nixlore.dev>
In-Reply-To: <102628@nixpkgs.nixlore.dev>
References: <102628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102628#issuecomment-721567307
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Backports are commonly done using `git cherry-pick -x` to keep a reference to the commit on master. Also, please add the word backport to the PR title.
> 
> Ok, hope I did that right, since its a merge commit.
> I will happily add "backport" to the title, but maybe we should update the [docs](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) on this then, if it is desired?
> (currently it says:
> 
> > The pull request title should be the commit title with the release version as prefix, e.g. [20.09]."
> 
> )

Contribution guidelines are mandatory, having backport in the title is just a matter of personal taste.
