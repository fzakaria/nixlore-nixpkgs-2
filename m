From: "ngaro" <ngaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Wed, 24 Dec 2025 02:21:01 +0000
Message-ID: <131353.c3688441409@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-3688441409
X-GitHub-Login: ngaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@occ and I  have both sent a PR to fix this. Until it's merged you can follow the instructions at https://wiki.nixos.org/wiki/NixOS_system_configuration#Importing_packages_from_multiple_nixpkgs_branches to use my version of byobu and the official `nixos/nixpgs` everything else. The url you should use is `"github:ngaro/nixpkgs/byobufix"`

(For those interested, the PR is https://github.com/NixOS/nixpkgs/pull/473879 )
