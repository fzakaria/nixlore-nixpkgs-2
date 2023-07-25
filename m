From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk_hid init at 0.1.5
Date: Tue, 25 Jul 2023 05:08:45 +0000
Message-ID: <232027.c1649133146@nixpkgs.nixlore.dev>
In-Reply-To: <232027@nixpkgs.nixlore.dev>
References: <232027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232027#issuecomment-1649133146
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh cool :D @Janik-Haag are you actually using it already?

I just played around with it a bit and packaging was easy so :shrug: 
But the package only contains the cli and not the gui since python packaging in nix is meh when you don't have a "actual python package" with like setuptools or pyproject.toml or something. Looking at the package now I should probably also add udev rules :see_no_evil: 

Nice to see the author of the package comment on my PR :D
If you want further disscusion this is probably not the right place and we should move to matrix or the fediverse :)
