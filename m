From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Mon, 14 Dec 2020 21:01:33 +0000
Message-ID: <102251.c744708026@nixpkgs.nixlore.dev>
In-Reply-To: <102251@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#issuecomment-744708026
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fail to see how this is a flaw in nix - checking the hash is more robust to scripts joining individual path components, no?
