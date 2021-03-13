From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: attempt to fix flatpak-spawn --clear-env
Date: Sat, 13 Mar 2021 18:27:32 +0000
Message-ID: <116236.c798745834@nixpkgs.nixlore.dev>
In-Reply-To: <116236@nixpkgs.nixlore.dev>
References: <116236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116236#issuecomment-798745834
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116236` at 7d1ad72a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  1 package failed to build (new failures):

- pantheon.appcenter <https://gist.github.com/5f352af9ed310cd21732355916cfb993>

  10 packages built successfully:

- flatpak <https://gist.github.com/f9cf037d8b7bfe6dbc3f4be06972a207>
- flatpak-builder <https://gist.github.com/02868cf85a93484dcb79d357c03010ba>
- gnome-builder <https://gist.github.com/0cf85f8f1c396b469ccbf8f3a9d5a2b2>
- gnome3.gnome-software <https://gist.github.com/96ed528a0c4dc0637d1da9058b476fd3>
- libsForQt5.discover <https://gist.github.com/aee984426af3aaf5e411ce6dc82c2fa3> (libsForQt515.discover ,plasma5Packages.discover)
- malcontent-ui <https://gist.github.com/2e98968ea18f92ab9f751347ec2f9981>
- pantheon.sideload <https://gist.github.com/df7c238ae97156566170663eec888682>
- vala-language-server <https://gist.github.com/d46bd0af5ca6364b5adaf8a6c81f22ed>
- xdg-desktop-portal <https://gist.github.com/db7eb89be186d92542e1a0272520004a>
- xdg-desktop-portal-gtk <https://gist.github.com/38c2cd9b8c79aa99da26349a8f8ce88c>

--------

Result of `nixpkgs-review pr 116236` at 7d1ad72a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  1 package failed to build (new failures):

- pantheon.appcenter <https://gist.github.com/3784f40e09a4bc11400fac0e3e16565e>

  10 packages built successfully:

- flatpak <https://gist.github.com/77a629178d5011f1694a6f059032124f>
- flatpak-builder <https://gist.github.com/a15e900f7dc833d38f91f08c41da9e75>
- gnome-builder <https://gist.github.com/ec883a4e6c459f9971ae851b8617643f>
- gnome3.gnome-software <https://gist.github.com/3a762d096ab2b938a3281f3b802233ce>
- libsForQt5.discover <https://gist.github.com/d5ce3b0ac10576937fef07a202b2fbe9> (libsForQt515.discover ,plasma5Packages.discover)
- malcontent-ui <https://gist.github.com/88e7a5757b4b36597c5502901b932b0e>
- pantheon.sideload <https://gist.github.com/1ac72cbba907a73d600a10ebb8dddb39>
- vala-language-server <https://gist.github.com/eabf9c085d926ec021f6515574d0f9b6>
- xdg-desktop-portal <https://gist.github.com/f3fa1eb276c68cfcb1e9f3146e52931a>
- xdg-desktop-portal-gtk <https://gist.github.com/066ca8ec595dc7e9e9ed88024f1e112c>
