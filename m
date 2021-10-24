From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.22.11 -> 0.23.2
Date: Sun, 24 Oct 2021 19:30:10 +0000
Message-ID: <142755.c950381210@nixpkgs.nixlore.dev>
In-Reply-To: <142755@nixpkgs.nixlore.dev>
References: <142755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142755#issuecomment-950381210
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think the mesonFlag `"-Dpipewire=enabled"` is still missing.
> 
> no, it is not. There is a function around it in line 68 that does it.

Ok, nevermind, I just skimmed the code, thanks for adding
