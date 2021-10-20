From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable Nvidia GBM patches for Sway
Date: Wed, 20 Oct 2021 22:12:08 +0000
Message-ID: <142234.c948076359@nixpkgs.nixlore.dev>
In-Reply-To: <142234@nixpkgs.nixlore.dev>
References: <142234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142234#issuecomment-948076359
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it's useful, I had to patch around sway in latest releases, my workaround are all here: https://github.com/cole-mickens/nixcfg/blob/c5f2e72a8fbd33e6b206cd4cfec7d514ab7e63ec/mixins/nvidia.nix (I'm using it right now, there's glitches fairly often, but it's daily-driver usable)

edit: updated to a newer rev with more accurate fixes.
