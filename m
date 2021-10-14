From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trellis: Revert removal of CMAKE_INSTALL_DATADIR
Date: Thu, 14 Oct 2021 17:00:39 +0000
Message-ID: <141602.r780027854@nixpkgs.nixlore.dev>
In-Reply-To: <141602@nixpkgs.nixlore.dev>
References: <141602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141602#pullrequestreview-780027854
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

It would be good if we could put something in `(install)CheckPhase` to prevent regressions here but I don't know if there's any simple, self-contained test off the top of my head.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
