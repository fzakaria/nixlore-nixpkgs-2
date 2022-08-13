From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka{,-bin}: 15.5.2 -> 15.6.3
Date: Sat, 13 Aug 2022 22:32:15 +0000
Message-ID: <185824.c1214239706@nixpkgs.nixlore.dev>
In-Reply-To: <185824@nixpkgs.nixlore.dev>
References: <185824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185824#issuecomment-1214239706
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal `NODE_PATH` seems to be set correctly - it already contains `/nix/store/fsvkchsrzsgsnk37gl021izqh1f60b4c-verda-1.10.0/lib/node_modules`.

I tried to play with the package along the lines suggested by @winterqt, but without success. I hope somebody more familiar with NodeJS will be able to continue.
