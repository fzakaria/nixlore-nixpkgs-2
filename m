From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: fix creation on BTRFS and refactor assertions
Date: Tue, 17 Jan 2023 00:30:07 +0000
Message-ID: <194343.c1384696894@nixpkgs.nixlore.dev>
In-Reply-To: <194343@nixpkgs.nixlore.dev>
References: <194343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194343#issuecomment-1384696894
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gives me `swapon: /swapfile: skipping - it appears to have holes.` on zfs but it's not a regression
