From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] haskellPackages: update stackage and hackage
Date: Mon, 25 Apr 2022 23:38:41 +0000
Message-ID: <169513.c1109142601@nixpkgs.nixlore.dev>
In-Reply-To: <169513@nixpkgs.nixlore.dev>
References: <169513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169513#issuecomment-1109142601
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@libjared It looks like `sensei` is failing to build on darwin: https://github.com/cdepillabout/nix-haskell-updates-status/tree/1de61c536d84beab6c343bf3bf2ec1915792623d.

Are you expecting that it works on Darwin?  Or could we just mark it broken on Darwin?
