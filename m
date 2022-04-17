From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes on arm64: fix coredns
Date: Sun, 17 Apr 2022 16:57:35 +0000
Message-ID: <130759.c1100915302@nixpkgs.nixlore.dev>
In-Reply-To: <130759@nixpkgs.nixlore.dev>
References: <130759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130759#issuecomment-1100915302
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not anymore, sorry.  
I gave up after a bit more tinkering and other problems, plus kubernetes had a bigger overhead than I liked, so I moved to managing rootles podman with a nix config.  
Meaning that my raspi4 is in "production" now so I can not test it much.

But jali-clarke is right, that other merge should have fixed this problem, so I'll close this.  
Sorry for forgetting about this.
