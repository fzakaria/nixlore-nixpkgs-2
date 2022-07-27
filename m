From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathcomp: 1.14.0 -> 1.15.0
Date: Wed, 27 Jul 2022 14:41:18 +0000
Message-ID: <180779.c1196851047@nixpkgs.nixlore.dev>
In-Reply-To: <180779@nixpkgs.nixlore.dev>
References: <180779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180779#issuecomment-1196851047
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to break `coqPackages.mathcomp-analysis`.

Actually, it's mathcomp-analysis which is broken, we need to make a release ASAP.


> Also, what’s the plan for odd-order (no longer available for Coq > 8.13)?

Oh really? I'll investigate.
