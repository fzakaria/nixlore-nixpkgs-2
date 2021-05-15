From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: startup fails with `Could not create EGL display object`
Date: Sat, 15 May 2021 06:09:48 +0000
Message-ID: <122671.c841607656@nixpkgs.nixlore.dev>
In-Reply-To: <122671@nixpkgs.nixlore.dev>
References: <122671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122671#issuecomment-841607656
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For whatever it is worth I found that I didn’t need the NixGL wrapper on Ubuntu if I also were running GNOME managed by Nix instead of the one used by Ubuntu by default.
