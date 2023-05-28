From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/lib/test-driver: enable EFI variable reads at runtime"
Date: Sun, 28 May 2023 11:06:45 +0000
Message-ID: <234599.c1566088341@nixpkgs.nixlore.dev>
In-Reply-To: <234599@nixpkgs.nixlore.dev>
References: <234599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234599#issuecomment-1566088341
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius i'm reverting this merge instead of quickly fixing it myself, because i had some questions to you about a domain specific implementation detail, see the testing with nix matrix group.
