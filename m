From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xorg.libX11 doesn't compile
Date: Tue, 10 Nov 2020 17:03:22 +0000
Message-ID: <103195.c724835812@nixpkgs.nixlore.dev>
In-Reply-To: <103195@nixpkgs.nixlore.dev>
References: <103195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103195#issuecomment-724835812
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bissected down to 89023c38fcef79ad135bf6070563be611c4c8d39

This contains a bump of libx11
