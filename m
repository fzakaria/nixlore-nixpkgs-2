From: "AdrieVanDijk" <AdrieVanDijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mlt glaxnimate missing from Kdenlive
Date: Sun, 15 Oct 2023 16:28:58 +0000
Message-ID: <209923.c1763440170@nixpkgs.nixlore.dev>
In-Reply-To: <209923@nixpkgs.nixlore.dev>
References: <209923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209923#issuecomment-1763440170
X-GitHub-Login: AdrieVanDijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lcuevastodoit said:
> 
> > You can install glaxnimate via snap using snap at the same time
> > `snap install glaxnimate`
> 
> Negative ghostrider.
> 
> Ubuntu 22.04 snap installed kdenlive (23.04.3)
> 
> When it starts up, it throws the same "missing glaxnimate" as the OP (only mine is in English). Aborted, snap installed glaxnimate, same error.

After installing the glaxnimate snap, I entered '/usr/bin/snap' as path for 'Animation editing' in the 'Default Apps' tab, (see 'Possible fix' from the OP) and then the error message did not appear anymore.
