From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Create make-btrfs-fs library to match make-ext4-fs.
Date: Fri, 08 Sep 2023 22:11:32 +0000
Message-ID: <91956.c1712279720@nixpkgs.nixlore.dev>
In-Reply-To: <91956@nixpkgs.nixlore.dev>
References: <91956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91956#issuecomment-1712279720
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should there be a compressImage option? https://github.com/NixOS/nixpkgs/blob/cd39cf1dbf3ead1df5f719146806fd98779529c1/nixos/lib/make-ext4-fs.nix#L90-L93

perhaps btrfs builtin compression?
