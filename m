From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex-oidc: 2.23.0 -> 2.27.0
Date: Wed, 13 Jan 2021 03:19:26 +0000
Message-ID: <109237.c759177888@nixpkgs.nixlore.dev>
In-Reply-To: <109237@nixpkgs.nixlore.dev>
References: <109237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109237#issuecomment-759177888
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ahh, ok. What does adding `-s` do? Do you mean adding it to ldflags, where it would be akin to `--strip-all`?
> 
> It strips. Yes please add it so ldflags but as it as -s to easier grep for it

OK, done.
