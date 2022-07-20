From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix broken seafile
Date: Wed, 20 Jul 2022 16:38:25 +0000
Message-ID: <178873.c1190507112@nixpkgs.nixlore.dev>
In-Reply-To: <178873@nixpkgs.nixlore.dev>
References: <178873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178873#issuecomment-1190507112
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce on 142da70 (x86_64 linux)
the exact command is nix-build nixos/tests/seafile.nix

@GrahamcOfBorg test seafile
