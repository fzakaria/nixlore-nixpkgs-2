From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet: 0.16.0 -> 0.16.3
Date: Mon, 11 Apr 2022 16:22:20 +0000
Message-ID: <168267.c1095267558@nixpkgs.nixlore.dev>
In-Reply-To: <168267@nixpkgs.nixlore.dev>
References: <168267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168267#issuecomment-1095267558
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

taler-exchange is failed to build since https://hydra.nixos.org/build/169008004 build.
taler-merchant is depending on taler-exchange so is above.
This PR is not the breakage.
