From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_latest: 5.15.12 -> 5.16
Date: Mon, 10 Jan 2022 12:37:32 +0000
Message-ID: <154237.c1008835266@nixpkgs.nixlore.dev>
In-Reply-To: <154237@nixpkgs.nixlore.dev>
References: <154237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154237#issuecomment-1008835266
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated batman-adv (an ouf-of-tree kmod for L2 mesh networking) to the latest version which claims 5.16 compatibility.

@ofBorg build linuxPackages_latest.batman_adv
