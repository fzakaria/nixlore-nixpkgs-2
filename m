From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: don't propagate headers-only packages via RUNPATH
Date: Sun, 09 Apr 2023 14:13:31 +0000
Message-ID: <225395.c1501138771@nixpkgs.nixlore.dev>
In-Reply-To: <225395@nixpkgs.nixlore.dev>
References: <225395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225395#issuecomment-1501138771
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built/ran `opentyrian`, `fheroes2`, `flare` and `qemu` on `x86_64-linux` successfully. I'm not sure what would be a good `passthru.tests` candidate for `SDL2`. There are so many games to pick from :)
