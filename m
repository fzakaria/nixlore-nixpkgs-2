From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-hardened: Do not block channel
Date: Fri, 06 Nov 2020 02:29:50 +0000
Message-ID: <102977.c722770788@nixpkgs.nixlore.dev>
In-Reply-To: <102977@nixpkgs.nixlore.dev>
References: <102977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102977#issuecomment-722770788
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Er to be clear, my question is whether we should remove nixos.tests.hardened from  nixos/release-combined.nix, for the same reason you’ve removed nixos.tests.latestKernel.hardened from nixos/release-combined.nix. (I’m not saying delete the tests themselves.)
