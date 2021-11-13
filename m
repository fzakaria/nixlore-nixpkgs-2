From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: remove fallocate and use dd as the main swap creation method
Date: Sat, 13 Nov 2021 15:17:58 +0000
Message-ID: <145758.c968084453@nixpkgs.nixlore.dev>
In-Reply-To: <145758@nixpkgs.nixlore.dev>
References: <145758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145758#issuecomment-968084453
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more source in favor of this recommendation: https://man.archlinux.org/man/swapon.8#Files_with_holes
