From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not wrap "luajithbtex" in a TeX project that does not use luatex
Date: Mon, 15 Mar 2021 10:48:17 +0000
Message-ID: <107721.c799318128@nixpkgs.nixlore.dev>
In-Reply-To: <107721@nixpkgs.nixlore.dev>
References: <107721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107721#issuecomment-799318128
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more tidbit of information - it appears that the version of WSL also plays its role; I tested the above derivation on a WSL2+Ubuntu-20.04, it works just fine.
