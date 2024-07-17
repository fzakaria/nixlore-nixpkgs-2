From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R2modman cant launch steam games
Date: Wed, 17 Jul 2024 21:16:56 +0000
Message-ID: <240369.c2234330009@nixpkgs.nixlore.dev>
In-Reply-To: <240369@nixpkgs.nixlore.dev>
References: <240369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240369#issuecomment-2234330009
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aidalgol hi there. ~~Are you perhaps planning on contributing [your change](https://github.com/mkg20001/nixpkgs/commit/01ed37376e8221bf68c9307e0e892fa3137f25e0) into nixpkgs?~~ (I just realised [it was](https://github.com/NixOS/nixpkgs/pull/254668)?)

Regardless, it seems to still not work for me, though I think it's because it's a proton game? I can open a new issue if you'd like, but here's the error I get when trying to launch both modded and vanilla:
```
Error: Error starting the game
Command failed: "Titanfall2.exe" -profile="/home/mib/.config/r2modmanPlus-local/Titanfall2/profiles/Default/R2Northstar" /bin/sh: line 1: Titanfall2.exe: command not found

Suggestion: Ensure that the game directory has been set correctly in the settings
```
