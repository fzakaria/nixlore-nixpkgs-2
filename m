From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracker-miners, gnome-music: add some gstreamer plugins
Date: Thu, 31 Mar 2022 01:53:32 +0000
Message-ID: <165923.c1083979951@nixpkgs.nixlore.dev>
In-Reply-To: <165923@nixpkgs.nixlore.dev>
References: <165923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165923#issuecomment-1083979951
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will need to build the ISO with `nix-build nixos/release.nix -A iso_gnome` and then check the result size.
