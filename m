From: "kero0" <kero0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building system when adding services.xserver.enable=true
Date: Mon, 30 Aug 2021 21:45:45 +0000
Message-ID: <136224.c908722878@nixpkgs.nixlore.dev>
In-Reply-To: <136224@nixpkgs.nixlore.dev>
References: <136224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136224#issuecomment-908722878
X-GitHub-Login: kero0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a minimum version of my config where adding that line causes the same error: [configuration.nix](https://pastebin.com/bxbDePxR) and [hardware-configuration.nix](https://pastebin.com/Jvxu0NDD)

I've removed everything else from my config so the error has to be happening somewhere here.
