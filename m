From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dae: init
Date: Mon, 07 Aug 2023 05:57:40 +0000
Message-ID: <247358.r1564597924@nixpkgs.nixlore.dev>
In-Reply-To: <247358@nixpkgs.nixlore.dev>
References: <247358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247358#pullrequestreview-1564597924
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks it's good here.

Last but not least, could you add `meta.mainProgram` in dae (https://github.com/NixOS/nixpkgs/blob/5faab29808a2d72f4ee0c44c8e850e4e6ada972f/pkgs/tools/networking/dae/default.nix#L57C1-L57C1) ?

Why? See this: https://github.com/NixOS/nixpkgs/pull/246386
