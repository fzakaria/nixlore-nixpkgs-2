From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazonImage: make statically sized again
Date: Sun, 22 Aug 2021 08:33:08 +0000
Message-ID: <121352.c903233633@nixpkgs.nixlore.dev>
In-Reply-To: <121352@nixpkgs.nixlore.dev>
References: <121352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121352#issuecomment-903233633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, the problem doesn't seem fixed:
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.amazonImageAutomaticSize.aarch64-linux/all
https://hydra.nixos.org/job/nixos/release-21.05/nixos.amazonImageAutomaticSize.aarch64-linux/all
