From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Go: Better subPackages and excludedPackages
Date: Mon, 28 Feb 2022 02:52:00 +0000
Message-ID: <161985.c1053822524@nixpkgs.nixlore.dev>
In-Reply-To: <161985@nixpkgs.nixlore.dev>
References: <161985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161985#issuecomment-1053822524
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'll rework the commits and get rid of some of the intermediate stages. Do you mean for just 2 commits though? That seems like squashing down a bit to far to me tbh.
> 
> Three commits in total. [d7d4df9](https://github.com/NixOS/nixpkgs/commit/d7d4df94c35d590c13b04e4e43b5ab15172d19a9), [334afc0](https://github.com/NixOS/nixpkgs/commit/334afc0330b276872a911f8d6677040045e736ef) can be left as they are. The changes to `go-{modules,packages}` + docs can be squashed into one commit.

also feels weird to me as I usually like to do one thing per commit, but ok.
