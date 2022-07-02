From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: fix cross-compilation
Date: Sat, 02 Jul 2022 21:34:06 +0000
Message-ID: <175058.c1172964570@nixpkgs.nixlore.dev>
In-Reply-To: <175058@nixpkgs.nixlore.dev>
References: <175058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175058#issuecomment-1172964570
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mindavi not sure what staging nixpkgs is for, but done

If a PR causes too many rebuilds (500 or so), it's supposed to go in the staging branch instead of master. https://nixos.org/manual/nixpkgs/stable/#submitting-changes-staging-branch
