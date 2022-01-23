From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python38Packages.irc: 19.0.1 -> 20.0.0"
Date: Sun, 23 Jan 2022 19:52:22 +0000
Message-ID: <156333.c1019554983@nixpkgs.nixlore.dev>
In-Reply-To: <156333@nixpkgs.nixlore.dev>
References: <156333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156333#issuecomment-1019554983
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was (accidentally?) updated in #153179 and broke heisenbridge build.

How about relaxing `heisenbridge`'s `irc` constraint?
