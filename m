From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-gtk breaks font hinting
Date: Sat, 03 Oct 2020 21:24:17 +0000
Message-ID: <93199.c703166551@nixpkgs.nixlore.dev>
In-Reply-To: <93199@nixpkgs.nixlore.dev>
References: <93199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93199#issuecomment-703166551
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I was missing `xdg-desktop-portal-gtk` in extraPortals, after I added that the hinting went back to being fine. Screensharing also work now \o/
