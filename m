From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to manually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?
Date: Sun, 04 Mar 2018 18:22:00 +0000
Message-ID: <191128.c1246030412@nixpkgs.nixlore.dev>
In-Reply-To: <191128@nixpkgs.nixlore.dev>
References: <191128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191128#issuecomment-1246030412
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For emacs users, it's worth noting that there's a packages that will let you update fetchgit, fetchurl, etc. shas directly within your editor:
https://github.com/jwiegley/nix-update-el
