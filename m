From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Tue, 26 Jul 2022 06:45:00 +0000
Message-ID: <182058.c1195073048@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1195073048
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is your suggestion to not rename the package and make it work? Or have an eval to fail loudly? (that would still require a rename).

Having it fail loudly and then changing the name to unfail it sounds great.

I'm still astonished that Hydra doesn't send notifications of any kind [and people seem to be okay with that](https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1188269844).  That is pretty demotivating.
