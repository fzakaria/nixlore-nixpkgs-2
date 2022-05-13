From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Fri, 13 May 2022 06:08:55 +0000
Message-ID: <147986.c1125689478@nixpkgs.nixlore.dev>
In-Reply-To: <147986@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#issuecomment-1125689478
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure why I was requested to review as I haven't had anything to do with either of these packages.
That said, I'm still a while away from being able to effectively test firefox on riscv64, since right now a basic successful ``nixos-rebuild`` is what I'm aiming for.
I'll see if I can properly test this (and I guess X, some window manager, and networkmanager) once that's complete. Current hardware is pretty slow on riscv, unfortunately.

That being said, the changes themselves look fine from a cursory look.
