From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] booster: init at 0.9
Date: Thu, 08 Dec 2022 21:13:10 +0000
Message-ID: <203017.c1343360976@nixpkgs.nixlore.dev>
In-Reply-To: <203017@nixpkgs.nixlore.dev>
References: <203017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203017#issuecomment-1343360976
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the community decides they do not want this package, I am happy to close this.

however, nixpkgs targets more than just nixos, it has darwin, bsd, and linux support to name a few. I know there are efforts to build non-nixos router firmware, and you could leverage booster in a container too.

also, I do not think anybody is committing to never support the initrd, just not as part of this change.
