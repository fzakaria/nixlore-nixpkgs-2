From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pkgsMusl.systemd: fix build for 250.4
Date: Fri, 25 Mar 2022 14:05:07 +0000
Message-ID: <165755.c1079060658@nixpkgs.nixlore.dev>
In-Reply-To: <165755@nixpkgs.nixlore.dev>
References: <165755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165755#issuecomment-1079060658
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli that's strange, I can build `pkgsMusl.systemd` on this branch just fine.  Could you post your pkgsMusl.cryptsetup log? (/nix/store/a7ycpsqi9c9lgflhf6rc3yib5drqa74c-cryptsetup-2.4.3 — we are at least talking about the same drv!)
