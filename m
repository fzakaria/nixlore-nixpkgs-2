From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] linux-libre.scripts: 17537 -> 17624
Date: Thu, 29 Oct 2020 08:53:21 +0000
Message-ID: <98768.c718492988@nixpkgs.nixlore.dev>
In-Reply-To: <98768@nixpkgs.nixlore.dev>
References: <98768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98768#issuecomment-718492988
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for the PR, and sorry I’m just getting around to it now towards the end of 20.03’s lifespan, but there’s still some time left for 20.03 so let’s try to get this in before the end.

PRs to release branches need to target `release-*` branches — the `nixos-*` branches are automatically updated once the `release-*` branches have been tested. You can change the target branch in the GitHub UI without having to make a new PR.
