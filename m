From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texi2html: Fix cross-platform build
Date: Fri, 04 Sep 2020 18:32:45 +0000
Message-ID: <97093.c687313274@nixpkgs.nixlore.dev>
In-Reply-To: <97093@nixpkgs.nixlore.dev>
References: <97093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97093#issuecomment-687313274
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe you can add `strictDeps = true` to make regressions less likely?
This applies to many of your cross-fixing PRs.
