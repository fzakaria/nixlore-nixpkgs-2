From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.pytest-aiohttp: 0.3.0 -> 1.0.3
Date: Thu, 03 Mar 2022 22:31:16 +0000
Message-ID: <158848.c1058573679@nixpkgs.nixlore.dev>
In-Reply-To: <158848@nixpkgs.nixlore.dev>
References: <158848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158848#issuecomment-1058573679
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I got to the same bisect result. Posted this to the matrix room earlier. Will need to do a packageOverride in home-assistant to resolve this.
