From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud23: 23.0.8 -> 23.0.9, nextcloud24: 24.0.4 -> 24.0.5
Date: Sat, 10 Sep 2022 16:22:48 +0000
Message-ID: <190646.r1103151048@nixpkgs.nixlore.dev>
In-Reply-To: <190646@nixpkgs.nixlore.dev>
References: <190646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190646#pullrequestreview-1103151048
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests pass, thank you!

While we are at it, change the redis configuration in `nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix` as well. Otherwise, you have my approval! :)
