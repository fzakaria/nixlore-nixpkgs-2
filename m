From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib: add /home to pathsNeededForBoot
Date: Sat, 03 Dec 2022 13:44:49 +0000
Message-ID: <203768.c1336163761@nixpkgs.nixlore.dev>
In-Reply-To: <203768@nixpkgs.nixlore.dev>
References: <203768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203768#issuecomment-1336163761
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not understand why this patch enlarges initrd? I think it only adds some instructions about mounting /home in stage 1. Could you elaborate it? @Artturin @mightyiam
