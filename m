From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-pmos-mobile: init at -pmos-2.2.0
Date: Tue, 11 Jul 2023 00:16:11 +0000
Message-ID: <121356.c1629906569@nixpkgs.nixlore.dev>
In-Reply-To: <121356@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356#issuecomment-1629906569
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the patch i shared above causes firefox to ignore touch input. i'm not sure if this is an issue only when using wayland, or sway, or if it's a packaging bug. either way, i'm finding it more practical to use webkit-based browsers on mobile (Tangram, epiphany), so putting this on hold.

but if anyone else makes progress on updating this package, ping me & i'll be happy to test it on hardware for you.
