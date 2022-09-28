From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nodePackages: patch node2nix for npm v7+ and switch to building package set with current nodejs
Date: Wed, 28 Sep 2022 14:57:42 +0000
Message-ID: <193337.c1261041145@nixpkgs.nixlore.dev>
In-Reply-To: <193337@nixpkgs.nixlore.dev>
References: <193337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193337#issuecomment-1261041145
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CI build failure https://github.com/NixOS/nixpkgs/actions/runs/3144204430/jobs/5109902065 My opinion on this personally is to merge as soon as the CI passes. This is important and it is prone to conflicts. We can fix the small details in subsequent PRs (if you don't mind of course)

I've rebased the PR to pull in the manual fix from #193338  (unlucky timing I guess that I rebased initially in the 1 hour manual was broken)
