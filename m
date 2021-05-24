From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nix-daemon: fix sandbox-paths option"
Date: Mon, 24 May 2021 13:51:42 +0000
Message-ID: <124258.c847056775@nixpkgs.nixlore.dev>
In-Reply-To: <124258@nixpkgs.nixlore.dev>
References: <124258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124258#issuecomment-847056775
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really glad you pushed for no more direct commits to master. I'm the case of this PR I think we should strongly suggest a motivation. From creation to self merge in about 10 minutes with no entry in the motivation section we're lacking a proper paper trail that discouraging direct pushes to master was supposed to benefit us with.

I understand that sometimes changes need to happen and they need to happen fast. I'm cases like that I think it's fine to go back and fill out the motivation section after the fact, but at least we eventually get that paper trail.
