From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 23:12:44 +0000
Message-ID: <201859.c1334566416@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1334566416
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > My point is that people won't do anything about this unless we force them to by merging this PR.
> 
> I'll give people another day at most to link more PRs to this thread and start reviewing/merging them. That will be the last call and anything after that will be broken and I am okay with that.

Please, let's wait until @abathur at least gives a try in fixing/workaround `resholve` first. This should be the last big issue here after `openjdk11`, and afterwards I think most of the remaining ones will be leaf packages.
