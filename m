From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: 2023.207.0 -> 2023.301.0
Date: Sat, 04 Mar 2023 09:59:57 +0000
Message-ID: <219192.c1454684724@nixpkgs.nixlore.dev>
In-Reply-To: <219192@nixpkgs.nixlore.dev>
References: <219192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219192#issuecomment-1454684724
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi there!
> 
> Can I modify `pkgs/games/osu-lazer/bin.nix` to add support for Darwin systems?
> 
> I want to check beforehand to prevent unwanted changes, thanks!

Yeah, I don't see why not to do so.

Please keep in mind though, would be really interesting to have some update script in this case since to update the hashes for platforms that you're not running currently is more difficult.
