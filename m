From: "undyamon" <undyamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: 1.4.1 -> 1.5.0
Date: Thu, 19 Oct 2023 09:53:15 +0000
Message-ID: <238457.c1770467055@nixpkgs.nixlore.dev>
In-Reply-To: <238457@nixpkgs.nixlore.dev>
References: <238457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238457#issuecomment-1770467055
X-GitHub-Login: undyamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I tried to test the build locally with 1.5.1 (basically updating the version and the `rev` and `hash` fields of all custom dependencies). Once in the menu, the game freezes on the second press of a button (so I can go down twice, or up twice or inside a menu entry, etc) but no error or report is displayed.

I don't know if this helps but the appimage version of the game, run with `appimage-run`, works and does not freeze.
