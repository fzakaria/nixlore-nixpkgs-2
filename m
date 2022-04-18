From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-cli writes absoloute executable store path to gitconfig
Date: Mon, 18 Apr 2022 03:05:01 +0000
Message-ID: <169115.c1101046826@nixpkgs.nixlore.dev>
In-Reply-To: <169115@nixpkgs.nixlore.dev>
References: <169115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169115#issuecomment-1101046826
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It remains a simple one-off workaround every user has a) find out about and b) apply manually.
> 
> A one off fix is fine. It's not like `.gitconfig` is a hidden or obscure file, most people have one and likely manage it directly via nix or at least keep it in a vcs. Certainly doesn't justify carrying a permanent patch.

Can you outline why carrying such a fix is not justified?
What's the problem with doing so?
