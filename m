From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VsCode is NOT unfree software
Date: Wed, 05 Jul 2023 16:51:43 +0000
Message-ID: <241716.c1622132638@nixpkgs.nixlore.dev>
In-Reply-To: <241716@nixpkgs.nixlore.dev>
References: <241716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241716#issuecomment-1622132638
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly that here is related to the reason that the precompiled binary is marked as unfree https://github.com/microsoft/vscode/issues/60#issuecomment-161792005

To summarize: if you compile that thing and build a own thing out of it, it's MIT (as that applies to the source), if you want to supply the Microsoft branded product, it's not.
Nixpks also ships a free distribution of code to be precisely [vscodium](https://search.nixos.org/packages?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=vscodium+).
