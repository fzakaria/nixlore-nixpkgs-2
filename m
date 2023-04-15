From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: BindMount certificate paths
Date: Sat, 15 Apr 2023 22:46:08 +0000
Message-ID: <206719.c1509992206@nixpkgs.nixlore.dev>
In-Reply-To: <206719@nixpkgs.nixlore.dev>
References: <206719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206719#issuecomment-1509992206
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg now passes the test as well.

> Please remove the merge commit before we merge this.

I rebased and removed the merge commit.

> > `nix-build -A kanidm.tests`
>
> Are you sure that triggers the NixOS integration test?

Yes it does :)
