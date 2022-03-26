From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove Python2 dependencies from nixos/gnome
Date: Sat, 26 Mar 2022 20:26:57 +0000
Message-ID: <165868.c1079768992@nixpkgs.nixlore.dev>
In-Reply-To: <165868@nixpkgs.nixlore.dev>
References: <165868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165868#issuecomment-1079768992
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it then be preferable to not introduce the new `logging` `nixos/telepathy` option and instead remove the enable-ment of telepathy on `nixos/gnome`?

Yeah, I thought we already did that. But apparently, we only removed it from GNOME Shell.
