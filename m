From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd-boot-builder.py: fix crash, clean up code
Date: Sat, 12 Feb 2022 06:44:39 +0000
Message-ID: <156798.r880828458@nixpkgs.nixlore.dev>
In-Reply-To: <156798@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798#pullrequestreview-880828458
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I spent ~30 minutes reading through these changes, and no issues jumped out. Overall it's a huge improvement in code quality. The test suite over at nixos/tests/systemd-boot.nix still seems to pass (if I ran it correctly).

Reviewed-by: edrex <edrex@users.noreply.github.com>
