From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: condition python2 behind new withPython argument
Date: Mon, 28 Nov 2022 14:54:48 +0000
Message-ID: <203395.c1329244698@nixpkgs.nixlore.dev>
In-Reply-To: <203395@nixpkgs.nixlore.dev>
References: <203395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203395#issuecomment-1329244698
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Afaik it is used for plugins and not as common.
> 
> @jtobin might have better information.

Arch Linux seems to ship it without support for Python, so this looks good: https://github.com/archlinux/svntogit-packages/blob/d25b5ac3e107623411b25ffde09cd74efc37c457/trunk/PKGBUILD#L50
