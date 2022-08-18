From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: 1.7.3 -> 2.0.0
Date: Thu, 18 Aug 2022 11:02:47 +0000
Message-ID: <187260.r1077148674@nixpkgs.nixlore.dev>
In-Reply-To: <187260@nixpkgs.nixlore.dev>
References: <187260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187260#pullrequestreview-1077148674
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `substituteInPlace` for `aiohttp` seems to be [out-dated](https://github.com/Rapptz/discord.py/blob/master/requirements.txt#L1).
