From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Wed, 19 Oct 2022 17:36:50 +0000
Message-ID: <196624.c1284356406@nixpkgs.nixlore.dev>
In-Reply-To: <196624@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#issuecomment-1284356406
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the PR just needs to be manually done
~ sandro on matrix

So I think we merge this PR with changes for the 22.11 release notes including the removal of polymc, and for 22.05 a manual backport PR which changes the 22.05 notes and is worded differently because the polymc package isn't getting removed there.
