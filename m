From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Sat, 24 Sep 2022 12:19:27 +0000
Message-ID: <191357.c1256956101@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#issuecomment-1256956101
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split out the non-Plasma-specific bits into their own PRs:

* minor module cleanup: https://github.com/NixOS/nixpkgs/pull/192761
* plasma-wayland-protocols update: https://github.com/NixOS/nixpkgs/pull/192762
* kde-rounded-corners update: https://github.com/NixOS/nixpkgs/pull/192763

Those should be good to merge before 5.26 drops.
