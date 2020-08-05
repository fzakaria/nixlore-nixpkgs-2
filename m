From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnunet{,-gtk}: bump to 0.13.1
Date: Wed, 05 Aug 2020 08:07:26 +0000
Message-ID: <94689.c669048319@nixpkgs.nixlore.dev>
In-Reply-To: <94689@nixpkgs.nixlore.dev>
References: <94689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94689#issuecomment-669048319
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good, weird localization behaviour of gnunet-fs-gtk seems to be gone, too.

Anybody against moving me as maintainer to default.nix and also inherit over to gtk.nix? Doesn't seem to make sense to just maintain one of the two when they even share the version number.
