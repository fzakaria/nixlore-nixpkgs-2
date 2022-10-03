From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare: 1.8.9 -> 1.9.2
Date: Mon, 03 Oct 2022 13:07:15 +0000
Message-ID: <192118.c1265412249@nixpkgs.nixlore.dev>
In-Reply-To: <192118@nixpkgs.nixlore.dev>
References: <192118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192118#issuecomment-1265412249
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of these games use XNA/FNA, which the EGS would install on Windows (or the Wine prefix) along with the game, but Legendary doesn't do it, so it's "normal" that they don't work OOTB.
Others (like Escapists) are known to be problematic.
Others... I don't know why they don't work on your end, World of Goo for example works just fine on my end (AMD Vega 6).
