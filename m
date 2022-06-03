From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen.kernel: fails to build since update to 5.18.0-zen1
Date: Fri, 03 Jun 2022 08:57:22 +0000
Message-ID: <175879.c1145750786@nixpkgs.nixlore.dev>
In-Reply-To: <175879@nixpkgs.nixlore.dev>
References: <175879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175879#issuecomment-1145750786
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/175433 should've gone to master and/or be merged with the next kernel bump or something if the rebuilds were *that* critical which I don't think they are. We could cherry-pick it if we need it now.
