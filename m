From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File roller can't unzip rar files correctly
Date: Wed, 30 Mar 2022 02:42:26 +0000
Message-ID: <166241.c1082561258@nixpkgs.nixlore.dev>
In-Reply-To: <166241@nixpkgs.nixlore.dev>
References: <166241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166241#issuecomment-1082561258
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested on https://releases.nixos.org/nixos/unstable/nixos-22.05pre364329.ce8cbe3c01f/nixos-gnome-22.05pre364329.ce8cbe3c01f-x86_64-linux.iso in gnome boxes. The result is a little different that the extracted file is 35M. But it's still broken since the origin file is 12k. And every time the result is pretty different.
