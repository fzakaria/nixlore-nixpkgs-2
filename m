From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Tue, 18 Oct 2022 14:04:53 +0000
Message-ID: <186316.c1282454042@nixpkgs.nixlore.dev>
In-Reply-To: <186316@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#issuecomment-1282454042
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Winter (2022-10-18 15:12:13)
> Also: I think some of these commits can be squashed. For example, I
> don't think we need a large auto-generated dependencies diff and then
> a switch to fetchYarnDeps (deleting that file) right after. If you
> disagree, though, happy to discuss.

I squashed the fixups :+1:

I prefer to keep the rest in separate commits in order to show the
individual steps to make the review easier.
