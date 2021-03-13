From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp-igd: 0.2.5 -> 1.2.0
Date: Sat, 13 Mar 2021 20:06:27 +0000
Message-ID: <116118.c798777532@nixpkgs.nixlore.dev>
In-Reply-To: <116118@nixpkgs.nixlore.dev>
References: <116118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116118#issuecomment-798777532
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Citrix failures are from needing to prefetch packages, same for `ib-controller`, haven't tested if they work when that's done.
I'll look into what's with `luakit`, my build machine ran out of space while building webkitgtk so I haven't gotten to the log.

> adapta-gtk-theme

Don't think that's related :sweat_smile: but I fixed the license for `gupnp-igd`. Not adding myself as a maintainer tho.
