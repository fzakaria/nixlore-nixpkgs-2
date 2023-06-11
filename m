From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 8.2.2 -> 8.2.4
Date: Sun, 11 Jun 2023 07:27:32 +0000
Message-ID: <234967.c1586054544@nixpkgs.nixlore.dev>
In-Reply-To: <234967@nixpkgs.nixlore.dev>
References: <234967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234967#issuecomment-1586054544
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks nix build due to failing to apply patches to boehmgc.
