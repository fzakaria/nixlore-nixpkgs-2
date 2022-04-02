From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron,google-chrome: Ozone/Wayland is broken
Date: Sat, 02 Apr 2022 09:21:19 +0000
Message-ID: <158175.c1086599272@nixpkgs.nixlore.dev>
In-Reply-To: <158175@nixpkgs.nixlore.dev>
References: <158175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158175#issuecomment-1086599272
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure if this is the bast way to do this, but I just updated from the current unstable to master with `nix flake lock --override-input nixpkgs github:NixOS/nixpkgs/master --update-input nixpkgs` (as unstable is apparenty currently blocked :/ ) The rebuild takes a while now sweat_smile

can confirm this works with element-desktop and slack :D nice 👍
