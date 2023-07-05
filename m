From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.15.0.4063 -> 5.15.2.4260
Date: Wed, 05 Jul 2023 10:26:01 +0000
Message-ID: <240462.c1621477140@nixpkgs.nixlore.dev>
In-Reply-To: <240462@nixpkgs.nixlore.dev>
References: <240462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240462#issuecomment-1621477140
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem right. On 23.05 we currently have zoom-us `5.14.7.2928` packaged (and not `5.15.0.4063`) which builds just fine. Please check again the nixpkgs flake input you use (as it seems like you use nix flakes)
