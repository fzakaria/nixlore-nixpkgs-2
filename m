From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingw: Disalbe FORTIFY_SOURCE by default.
Date: Thu, 12 Aug 2021 06:39:41 +0000
Message-ID: <133479.c897388008@nixpkgs.nixlore.dev>
In-Reply-To: <133479@nixpkgs.nixlore.dev>
References: <133479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133479#issuecomment-897388008
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record: I did *not* break `pkgs.gmp` as would be discoverable by `nixpkgs-review`, as @shlevy seems to feel the need to imply constantly. I assume some cross package he uses broke.
