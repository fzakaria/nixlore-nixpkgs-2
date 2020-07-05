From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slack does not work with kernelPackages set to linuxPackages_latest_hardened
Date: Sun, 05 Jul 2020 04:23:16 +0000
Message-ID: <91973.c653840393@nixpkgs.nixlore.dev>
In-Reply-To: <91973@nixpkgs.nixlore.dev>
References: <91973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91973#issuecomment-653840393
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, just happened to read the documentation and found what you mean with the profile, so my answer is no, I do not.

For those curious:
- https://nixos.org/nixos/manual/index.html#sec-profile-hardened
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/hardened.nix
