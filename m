From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cjs upgrade
Date: Tue, 29 Sep 2020 15:01:35 +0000
Message-ID: <99008.c700766324@nixpkgs.nixlore.dev>
In-Reply-To: <99008@nixpkgs.nixlore.dev>
References: <99008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99008#issuecomment-700766324
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace are we interested in having a `./generic.nix` for all the spidermonkey derivations?

It would be best to not duplicate them. But I think at some point they diverged greatly, and there's already code committed here. So I would say a bug for "later". And, yeah, I've thought about this too.
