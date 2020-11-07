From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Add documentationTarball to lib
Date: Sat, 07 Nov 2020 11:26:40 +0000
Message-ID: <103066.c723433745@nixpkgs.nixlore.dev>
In-Reply-To: <103066@nixpkgs.nixlore.dev>
References: <103066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103066#issuecomment-723433745
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!  Would you be willing to add a test for this?

I'm imaging something similar to the `shellFor` test:

https://github.com/NixOS/nixpkgs/blob/126e5c1bd15a26688b387da1a33b8b20e058b15d/pkgs/test/haskell-shellFor/default.nix
