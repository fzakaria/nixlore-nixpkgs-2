From: "afix-space" <afix-space@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add/vim plugin shellcheck
Date: Wed, 10 Feb 2021 21:22:07 +0000
Message-ID: <112573.c777044698@nixpkgs.nixlore.dev>
In-Reply-To: <112573@nixpkgs.nixlore.dev>
References: <112573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112573#issuecomment-777044698
X-GitHub-Login: afix-space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I erased the 2 commits, sync/merge fork and rebase PR branch to master. Everything seems clean.
But when ./update.py --add  "itspriddle/vim-shellcheck", it fails before the 1st commit with error like this :
https://gist.github.com/afix-space/551f0be009e7150bf0b7ff04300931d0
I can't spend more time on it right now (unless you know exactly why ). if it works for you and have some time you are welcome to make a PR, but it really does not matter if not, it can wait a bit.
(I'm trying a new general update before moving on => same error...)
