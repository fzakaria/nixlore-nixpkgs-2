From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sun, 30 Oct 2022 20:55:50 +0000
Message-ID: <191768.c1296349089@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1296349089
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree. There was quite a number of bugs (and there still are bugs, and pretty nasty ones that can't be fixed easily, like the fact that there's no more documentation, yikes). I've put in effort to fix them ASAP, but the damage is already done. I hope I've done as good of a job of salvaging the situation as I think I did, though.

Reverting would also have been an option (although it seems people have already started migrating their configuration), this would also have alleviated the pressure on you to get this done in time for the 22.11 release which is coming up relatively quickly.
