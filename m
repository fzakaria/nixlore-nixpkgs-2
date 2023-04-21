From: "francocalvo" <francocalvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BROKEN PACKAGE: Bottles doesn't start at all after the last update
Date: Fri, 21 Apr 2023 02:38:14 +0000
Message-ID: <226766.c1517176856@nixpkgs.nixlore.dev>
In-Reply-To: <226766@nixpkgs.nixlore.dev>
References: <226766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226766#issuecomment-1517176856
X-GitHub-Login: francocalvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm doing something wrong, but I have the same problem. I've updated the flake and rebuild, and it hangs in the same place.  I also added `programs.dconf.enable = true`, but it didn't help.
