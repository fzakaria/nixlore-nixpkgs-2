From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smpeg: unbreak on darwin
Date: Thu, 03 Aug 2023 20:23:45 +0000
Message-ID: <247010.c1664600854@nixpkgs.nixlore.dev>
In-Reply-To: <247010@nixpkgs.nixlore.dev>
References: <247010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247010#issuecomment-1664600854
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 247010` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- abuse
- freedroid
- gargoyle
- onscripter-en
- pokerth
- pokerth-server
- rott
- rott-shareware
- titanion
- torus-trooper
- tumiki-fighters
- xmoto

  6 packages failed to build:

- barrage
- hheretic
- hhexen
- ltris
- powermanga
- tecnoballz

  11 packages built:

- SDL_mixer
- frozen-bubble
- frozen-bubble.devdoc
- hyperrogue
- odamex
- perl534Packages.SDL
- perl534Packages.SDL.devdoc
- perl536Packages.SDL
- perl536Packages.SDL.devdoc
- smpeg
- smpeg.dev
