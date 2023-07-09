From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: add plugin support
Date: Sun, 09 Jul 2023 12:40:28 +0000
Message-ID: <240521.c1627704824@nixpkgs.nixlore.dev>
In-Reply-To: <240521@nixpkgs.nixlore.dev>
References: <240521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240521#issuecomment-1627704824
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You CD into your local clone where you did the git revert and build with `nix-build -A $package` without specifying a channel.

No worries nix is a lot and most of it isn't documented in an easily findable way.
