From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Split out CoqIDE by default when Coq >= 8.14.
Date: Fri, 08 Jul 2022 13:25:34 +0000
Message-ID: <180385.c1178987350@nixpkgs.nixlore.dev>
In-Reply-To: <180385@nixpkgs.nixlore.dev>
References: <180385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180385#issuecomment-1178987350
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strangely, the attribute `coqPackages.coqide.version` equals `"dev"` (instead of `"8.15.2"`). Is that expected?

I think because there are no declared releases...
