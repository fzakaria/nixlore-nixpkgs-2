From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portmod does not build mods for Fallout: New Vegas.
Date: Sun, 06 Nov 2022 15:15:32 +0000
Message-ID: <197624.c1304824031@nixpkgs.nixlore.dev>
In-Reply-To: <197624@nixpkgs.nixlore.dev>
References: <197624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197624#issuecomment-1304824031
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it need a forked version of bsatool (from OpenMW) at https://gitlab.com/bmwinger/bsatool2/-/tree/main. I’ll add it while also updating portmod.
