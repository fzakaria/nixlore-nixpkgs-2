From: "Hariss-Gills" <Hariss-Gills@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty: EGL: failed to get EGL display: Success
Date: Sat, 15 Jun 2024 13:10:36 +0000
Message-ID: <226566.c2169567159@nixpkgs.nixlore.dev>
In-Reply-To: <226566@nixpkgs.nixlore.dev>
References: <226566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226566#issuecomment-2169567159
X-GitHub-Login: Hariss-Gills
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @igorgue. I use AMD's integrated graphics and simply downgraded the `mesa` package [using the pacman cache](https://wiki.archlinux.org/title/downgrading_packages#Using_the_pacman_cache).
