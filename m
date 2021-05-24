From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plocate
Date: Mon, 24 May 2021 13:49:33 +0000
Message-ID: <124081.c847055394@nixpkgs.nixlore.dev>
In-Reply-To: <124081@nixpkgs.nixlore.dev>
References: <124081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124081#issuecomment-847055394
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we already have a `locate` module in nixos - when I built my own module, I completely disregarded that and just made one for `plocate`. So it has to be incorporated properly which I'm not likely to get done within the near future. I'll open 2 PRs. One for the package and one for the draft module to serve as inspiration in case somebody chooses to run with it.
