From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump R packages
Date: Tue, 22 Jun 2021 04:36:52 +0000
Message-ID: <121819.c865526470@nixpkgs.nixlore.dev>
In-Reply-To: <121819@nixpkgs.nixlore.dev>
References: <121819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121819#issuecomment-865526470
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When someone with merge privileges is ready to act on this,  I had the same problem, but I missed this PR. #122409 is a duplicate that also bumps cran and bioc package sets. #122409 adds a few package fixes as well.

I also submitted #122408, which picks whatever version of BioConductor matches the current R version. I just couldn't figure out how to stop it failing the editor_config checks.

Is there a way to merge PRs?
