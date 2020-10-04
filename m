From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] sawfish: fix build by replacing gdk-pixbuf with gdk-pixbuf-xlib
Date: Sun, 04 Oct 2020 16:01:53 +0000
Message-ID: <99537.c703276527@nixpkgs.nixlore.dev>
In-Reply-To: <99537@nixpkgs.nixlore.dev>
References: <99537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99537#issuecomment-703276527
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak I usually use `services.xserver.sawfish.enable` option on configuration.nix file.

On the other hand I didn't test naked X11 yet.
