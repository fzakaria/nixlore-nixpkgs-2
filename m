From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: fix nix-shell eval w/nixUnstable
Date: Fri, 11 Sep 2020 21:38:37 +0000
Message-ID: <97807.c691323350@nixpkgs.nixlore.dev>
In-Reply-To: <97807@nixpkgs.nixlore.dev>
References: <97807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97807#issuecomment-691323350
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: IMHO we should backport this to 20.09 *and* 20.03 to allow users of `nixUnstable` to use `nix-shell` on their nixpkgs checkouts.
