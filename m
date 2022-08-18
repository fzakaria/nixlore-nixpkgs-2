From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: 1.7.3 -> 2.0.0
Date: Thu, 18 Aug 2022 11:40:18 +0000
Message-ID: <187260.c1219389429@nixpkgs.nixlore.dev>
In-Reply-To: <187260@nixpkgs.nixlore.dev>
References: <187260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187260#issuecomment-1219389429
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `substituteInPlace` for `aiohttp` seems to be [out-dated](https://github.com/Rapptz/discord.py/blob/master/requirements.txt#L1).

You're right! Fixed that.
