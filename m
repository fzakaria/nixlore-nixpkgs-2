From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: revert change to extraMakeWrapperArgs
Date: Sat, 31 Oct 2020 15:28:44 +0000
Message-ID: <102231.c719948940@nixpkgs.nixlore.dev>
In-Reply-To: <102231@nixpkgs.nixlore.dev>
References: <102231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102231#issuecomment-719948940
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto, The same problem ([nix-community/home-manager#1577](https://github.com/nix-community/home-manager/issues/1577)) cropped up for me today. This fixes it for me 
(nikpkgs @ db157224ef26d088b66d30b62a50f602ef526545 and home-manager @ [a98ec6e](https://github.com/nix-community/home-manager/commit/a98ec6ec158686387d66654ea96153ec06be33d7))

Thanks :+1:
