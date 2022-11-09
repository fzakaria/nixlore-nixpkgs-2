From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_4_9: remove
Date: Wed, 09 Nov 2022 00:39:07 +0000
Message-ID: <200218.c1308033104@nixpkgs.nixlore.dev>
In-Reply-To: <200218@nixpkgs.nixlore.dev>
References: <200218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200218#issuecomment-1308033104
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also allow us to drop a bunch of conditionals from `pkgs/os-specific/linux/kernel/common-config.nix`, but that can be done in a separate PR.
