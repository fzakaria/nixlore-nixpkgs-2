From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: magic-wormhole-transit-relay: Cannot get environment
Date: Tue, 24 May 2022 19:10:53 +0000
Message-ID: <164775.c1136334514@nixpkgs.nixlore.dev>
In-Reply-To: <164775@nixpkgs.nixlore.dev>
References: <164775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164775#issuecomment-1136334514
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue is from March, you adopted the package in May

Good catch @piegamesde . Sorry didnt mean to mislead anyone

> Thanks for catching this. At least in my testing this did not happen.

@SuperSandro2000 seem like it was something else that caused this issue but your PR was just an interesting observation for the `dropin.cache` and how its was used by twisted (`trial` in this case). Sorry didnt mean to point any fingers just trying to give some hints from what I came across in my research.
