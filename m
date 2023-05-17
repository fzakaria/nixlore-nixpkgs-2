From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_26: init at 26.0
Date: Wed, 17 May 2023 17:24:22 +0000
Message-ID: <232278.c1551792733@nixpkgs.nixlore.dev>
In-Reply-To: <232278@nixpkgs.nixlore.dev>
References: <232278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232278#issuecomment-1551792733
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add it under packages at the bottom of the beam-packages file 

https://github.com/NixOS/nixpkgs/blob/6d2625077656bf20f0f0b01881d49d7d8671cc2f/pkgs/top-level/beam-packages.nix#L115
