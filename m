From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> 0.6.17
Date: Wed, 02 Feb 2022 16:39:39 +0000
Message-ID: <157251.c1028130429@nixpkgs.nixlore.dev>
In-Reply-To: <157251@nixpkgs.nixlore.dev>
References: <157251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157251#issuecomment-1028130429
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakobneufeld 
The AUR recipe is just the .deb file + some dependencies, maybe we could try that too:
- [AUR recipe](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=nuclear-player-bin)
- [NixOS packaging .deb files](https://unix.stackexchange.com/a/523174)
