From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] firefox-wayland: fix screen sharing using pipewire
Date: Thu, 14 Jan 2021 10:36:49 +0000
Message-ID: <107699.c760110405@nixpkgs.nixlore.dev>
In-Reply-To: <107699@nixpkgs.nixlore.dev>
References: <107699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107699#issuecomment-760110405
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got merged into `nixos-20.09`. Please never merge anything into `nixos-20.09` but use either `release-20.09` or `staging-20.09` for that.

Now we have cache misses for firefox on the stable release.

Any idea on how to proceed from that? Do we need to force push to `nixos-20.09`?
