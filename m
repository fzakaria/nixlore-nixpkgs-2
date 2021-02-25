From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tzdata cross-compilation
Date: Thu, 25 Feb 2021 18:23:08 +0000
Message-ID: <113819.c786106533@nixpkgs.nixlore.dev>
In-Reply-To: <113819@nixpkgs.nixlore.dev>
References: <113819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113819#issuecomment-786106533
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every couple weeks or so, a batch of commits from staging are merged into staging-next. That batch runs on hydra, and once any regressions are sorted out, it's merged into master. There's already a batch in staging-next, so this fix will probably be part of the next one.
More info here: https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md
