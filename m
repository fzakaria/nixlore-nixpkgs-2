From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway-contrib has changed repo
Date: Mon, 07 Aug 2023 22:16:23 +0000
Message-ID: <247231.c1668646822@nixpkgs.nixlore.dev>
In-Reply-To: <247231@nixpkgs.nixlore.dev>
References: <247231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247231#issuecomment-1668646822
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I guess nixpkgs-wayland is slightly ahead, and we'll have this problem when nixos-unstable updates sway.

Yes, that's a nixpkgs-wayland problem/regression/bug. Nixpkgs is still fine. We just have to update the package before the next Sway update but it might indeed be best to do this in advance.
