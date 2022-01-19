From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnome2.vte: drop with all reverse dependencies
Date: Wed, 19 Jan 2022 12:45:53 +0000
Message-ID: <155048.c1016432212@nixpkgs.nixlore.dev>
In-Reply-To: <155048@nixpkgs.nixlore.dev>
References: <155048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155048#issuecomment-1016432212
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed two typos on the evilvte throw, but otherwise I consider it to be fine. Not sure where I would add a throw for gnome2.vte, since it has no aliases file and I'm not sure adding aliases to gnome2s default.nix is allowed.
