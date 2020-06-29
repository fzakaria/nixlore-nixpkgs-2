From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/initrd-network-ssh: fix with real initrd secrets implementation
Date: Mon, 29 Jun 2020 00:38:48 +0000
Message-ID: <91744.c650846397@nixpkgs.nixlore.dev>
In-Reply-To: <91744@nixpkgs.nixlore.dev>
References: <91744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91744#issuecomment-650846397
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `virtualisation.useBootLoader` is broken on aarch64 and it looks pretty involved to make it work.
