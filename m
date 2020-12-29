From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matomo: point path.geoip2 outside of the nix store.
Date: Tue, 29 Dec 2020 14:59:55 +0000
Message-ID: <100617.r559569728@nixpkgs.nixlore.dev>
In-Reply-To: <100617@nixpkgs.nixlore.dev>
References: <100617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100617#pullrequestreview-559569728
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested this and it fixes the issue, downloads DBIP file correctly and can be enabled right after.

CC @Kiwi @florianjacob

Reviewed-by: sorki <sorki@users.noreply.github.com>
