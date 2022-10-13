From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: overwatch 2 - Nvidia X Error: Overflow with BadValue (MIT-SHM).
Date: Thu, 13 Oct 2022 20:09:46 +0000
Message-ID: <195126.c1278124741@nixpkgs.nixlore.dev>
In-Reply-To: <195126@nixpkgs.nixlore.dev>
References: <195126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195126#issuecomment-1278124741
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah i have yet to figure out what the explorer.exe explosion stems from. I have also hit the issue when trying to run wine-tkg from nix-gaming. https://github.com/fufexan/nix-gaming/issues/27

There is also an issue of `MIT-SHM` from wine staging here. Untested if normal wine is affected by this as well, as Blizzard does not launch on it. Would love input from someone with more experience with debugging Wine.
