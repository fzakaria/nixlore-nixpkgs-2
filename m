From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsd: patch dependent packages to be compatible with version in nixpkgs
Date: Wed, 06 Oct 2021 19:34:29 +0000
Message-ID: <140523.c936977641@nixpkgs.nixlore.dev>
In-Reply-To: <140523@nixpkgs.nixlore.dev>
References: <140523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140523#issuecomment-936977641
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140523` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- kexi
- libsForQt512.kreport
- libsForQt512.marble
- libsForQt514.kreport
- libsForQt514.marble

  1 package failed to build:

- calligra

  5 packages built:

- digikam
- foxtrotgps
- libsForQt5.kreport (libsForQt515.kreport ,plasma5Packages.kreport)
- libsForQt5.marble (libsForQt515.marble ,plasma5Packages.marble)
- zombietrackergps
