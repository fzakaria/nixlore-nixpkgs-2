From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: add jmespath by default
Date: Fri, 25 Jul 2025 20:31:46 +0000
Message-ID: <173364.c3120260201@nixpkgs.nixlore.dev>
In-Reply-To: <173364@nixpkgs.nixlore.dev>
References: <173364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173364#issuecomment-3120260201
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really useful addition, played around a little with `extraPackages` and can see a lot of benefits in UX. Would you mind to rebase once more, @stasjok to solve the merge conflict?
From a maintainer perspective I'm fine with giving my approval but I fear that adding `jmespath` and the introdcution of `extraPackages` should be separate PRs?
