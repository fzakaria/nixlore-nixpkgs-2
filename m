From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: fix tests on Darwin
Date: Sun, 20 Feb 2022 04:26:27 +0000
Message-ID: <160959.c1046160633@nixpkgs.nixlore.dev>
In-Reply-To: <160959@nixpkgs.nixlore.dev>
References: <160959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160959#issuecomment-1046160633
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean does the build fail only on Darwin? Yes I think so. I did it against staging because the rebuilds on Darwin was like 2,000 packages.
