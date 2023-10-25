From: "SrEstegosaurio" <SrEstegosaurio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Wed, 25 Oct 2023 16:25:43 +0000
Message-ID: <238101.c1779639789@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1779639789
X-GitHub-Login: SrEstegosaurio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you do it? As far as i understand it, gamescope is a compositor made for steamdeck

You can actually disable it via options with `programs.steam.gamescopeSession.enable`.

I've tried this and so far got no luck with it.
