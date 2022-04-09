From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox (all versions): some WebExtensions and first boot landing page crash silently
Date: Sat, 09 Apr 2022 22:21:23 +0000
Message-ID: <167785.c1094133760@nixpkgs.nixlore.dev>
In-Reply-To: <167785@nixpkgs.nixlore.dev>
References: <167785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1094133760
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be worked-around by exporting `MOZ_DISABLE_CONTENT_SANDBOX=1`.

Don't roll with this. Please look for one of the two other recommended workarounds instead.

- https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1094071798
- https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1094131737
