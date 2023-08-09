From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/toplevel: only pass `kernelParams` if `boot.kernel.enable`
Date: Wed, 09 Aug 2023 13:14:05 +0000
Message-ID: <246775.c1671305771@nixpkgs.nixlore.dev>
In-Reply-To: <246775@nixpkgs.nixlore.dev>
References: <246775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246775#issuecomment-1671305771
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're fine. Looks like I misspelled some, and ofborg tries to eval tests that aren't defined for darwin. Looks good otherwise.
