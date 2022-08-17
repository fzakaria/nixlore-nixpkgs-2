From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-22.05] linuxPackages.xpadneo: 0.9.1 -> 0.9.4
Date: Wed, 17 Aug 2022 23:35:27 +0000
Message-ID: <187130.r1076532614@nixpkgs.nixlore.dev>
In-Reply-To: <187130@nixpkgs.nixlore.dev>
References: <187130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187130#pullrequestreview-1076532614
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The failing packages were already failing on release-22.05, because `linux_5_4_hardened` & `linux_latest_libre` fail to build.

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
