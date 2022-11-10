From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cinnamon: make it possible to remove core packages
Date: Thu, 10 Nov 2022 06:49:41 +0000
Message-ID: <200167.c1309846992@nixpkgs.nixlore.dev>
In-Reply-To: <200167@nixpkgs.nixlore.dev>
References: <200167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200167#issuecomment-1309846992
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I am introducing typos in my "fix some typos" commit message, it is now fixed :-/
With https://github.com/NixOS/nixpkgs/pull/200167/commits/8380ac45386c8dcd9ea372eb761ce2ef74f71cbc it should be actually possible to remove mint themes in a single line, without having to touch the greeter settings.

@ofborg test cinnamon
