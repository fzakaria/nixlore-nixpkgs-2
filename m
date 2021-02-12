From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add /var/lib/nixos to pathsNeededForBoot
Date: Fri, 12 Feb 2021 03:45:04 +0000
Message-ID: <112823.c777949641@nixpkgs.nixlore.dev>
In-Reply-To: <112823@nixpkgs.nixlore.dev>
References: <112823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112823#issuecomment-777949641
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built a system and `/var/lib/nixos` is on its own `zfs` partition. I don't think I have rebooted this system yet. Should I expect any problems when I do? 🤔
