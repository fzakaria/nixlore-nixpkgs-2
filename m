From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Fri, 31 May 2024 07:12:38 +0000
Message-ID: <259275.c2141366727@nixpkgs.nixlore.dev>
In-Reply-To: <259275@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-2141366727
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a [PR](https://github.com/jpds/nixpkgs/pull/1) on @jpds's branch for this PR that should help with rebasing. The PR is based on a branch I made that's rebased. My PR depends on #316076, which will update `caddy` . After #316076 is merged, they can reset their branch to the commit of the update and then merge my PR to their branch. That should hopefully rebase this PR.
