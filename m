From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian fails to open URLs
Date: Tue, 14 Sep 2021 19:33:11 +0000
Message-ID: <137871.c919454198@nixpkgs.nixlore.dev>
In-Reply-To: <137871@nixpkgs.nixlore.dev>
References: <137871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137871#issuecomment-919454198
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, i did `NIXPKGS_ALLOW_UNFREE=1 nix shell --impure .#obsidian` in local working copy with those changes reverted.

Didn't seem to change anything. Hopefully that was a valid procedure for testing.
