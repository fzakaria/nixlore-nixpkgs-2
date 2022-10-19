From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nix-darwin/home-manager] manual-combined.xml fails to validate
Date: Wed, 19 Oct 2022 16:17:15 +0000
Message-ID: <196651.c1284264486@nixpkgs.nixlore.dev>
In-Reply-To: <196651@nixpkgs.nixlore.dev>
References: <196651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196651#issuecomment-1284264486
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So... strictly speaking it is a hm/nix-darwin issue because these manpages don't quote their `"` correctly in option names (which is now necessary and the whole point of the PR in question).
> 
> I'll file a patch for `rycee/nmd` later that should ifx it for `home-manager`.

ahh, sorry about that and thank you for fixing!!
