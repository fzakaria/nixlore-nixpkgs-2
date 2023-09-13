From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Linux kernel updates 2023-09-13
Date: Wed, 13 Sep 2023 17:25:51 +0000
Message-ID: <254977.c1718033143@nixpkgs.nixlore.dev>
In-Reply-To: <254977@nixpkgs.nixlore.dev>
References: <254977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254977#issuecomment-1718033143
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  linux-rt_5_10: 5.10.186-rt91 -> 5.10.192-rt92 

I'm pretty sure that this one won't build, 5.10.192 is known to not compile (IIRC). Rebased it out of my last two bumps ;-)
