From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP: All SSL/TLS BINDs fail in nixos-unstable
Date: Mon, 06 Nov 2023 02:07:15 +0000
Message-ID: <258833.c1793969868@nixpkgs.nixlore.dev>
In-Reply-To: <258833@nixpkgs.nixlore.dev>
References: <258833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258833#issuecomment-1793969868
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay! Interesting developments!

This also happens if i pin the `openldap` as package to bc571a7386d20d50f6a6a71c66598695237afacb and `nixos-23-05` (currently aeefe2054617cae501809b82b44a8e8f7be7cc4b). 

So its not an issue with openldap itself. :thinking:
