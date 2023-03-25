From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "logseq: Fix publishing graph"
Date: Sat, 25 Mar 2023 10:36:25 +0000
Message-ID: <219281.c1483790457@nixpkgs.nixlore.dev>
In-Reply-To: <219281@nixpkgs.nixlore.dev>
References: <219281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219281#issuecomment-1483790457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Funny, I can close the PR, but not merge it... Dunno if adding myself as a maintainer would change that. I wonder what the point of being a package maintainer is if one cannot merge PRs related to the package 🤷

This is normal when you do not have permissions to merge. It is really hard to prove that you are only touching your package, so it is not really possible to give every maintainer permissions for their own packages only.

I assume the ghost is the maintainer still in meta.maintainers? If so I am going to drop them treewide.
