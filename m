From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please don't force push to haskell-updates
Date: Wed, 17 Feb 2021 08:35:42 +0000
Message-ID: <113374.c780394890@nixpkgs.nixlore.dev>
In-Reply-To: <113374@nixpkgs.nixlore.dev>
References: <113374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113374#issuecomment-780394890
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebase haskell-updates once per week before I merge to clean up the history. This is kinda important because we have so many automatic commits to the branch that would otherwise create an unreadable mess of back and forth merges.
