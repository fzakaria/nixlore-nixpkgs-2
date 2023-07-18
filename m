From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.magick: init at 1.6.0
Date: Tue, 18 Jul 2023 19:03:12 +0000
Message-ID: <243687.c1640813386@nixpkgs.nixlore.dev>
In-Reply-To: <243687@nixpkgs.nixlore.dev>
References: <243687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243687#issuecomment-1640813386
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or simpler: `meta.broken =  !isLuaJIT; `:D
