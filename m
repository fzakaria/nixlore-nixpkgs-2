From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vncdo: 0.11.2 -> 0.12.0
Date: Wed, 09 Dec 2020 14:43:42 +0000
Message-ID: <106380.c741816814@nixpkgs.nixlore.dev>
In-Reply-To: <106380@nixpkgs.nixlore.dev>
References: <106380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106380#issuecomment-741816814
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see "15.19.2.2.3. toPythonApplication function" in the Nixpkgs manual. I got confused with the diffs and see you've done this now, so ignore my other comment, my apologies!

What's left is to move the expression under `pkgs/development/python-modules.nix`.
