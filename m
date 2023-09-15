From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.bitsandbytes does not work with python3Packages.transformers
Date: Fri, 15 Sep 2023 18:07:31 +0000
Message-ID: <255230.c1721658859@nixpkgs.nixlore.dev>
In-Reply-To: <255230@nixpkgs.nixlore.dev>
References: <255230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255230#issuecomment-1721658859
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.  It was working for me with `transformers` before the last version bump, so it might have broken at that time or later.  I'll take a look sometime but not sure it will be in the next week.

Also, this is probably a more general CUDA issue with the package, so changing the title might be appropriate.
