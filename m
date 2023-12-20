From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Wed, 20 Dec 2023 18:03:13 +0000
Message-ID: <169143.c1864908106@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-1864908106
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix evolved massively since. None of those improvements are available to wayland sessions.
