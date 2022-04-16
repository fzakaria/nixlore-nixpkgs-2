From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/logrotate:_use_packages_from_buildPackage?= =?utf-8?q?s_in_configuration_che=E2=80=A6?=
Date: Sat, 16 Apr 2022 02:09:47 +0000
Message-ID: <166992.c1100508904@nixpkgs.nixlore.dev>
In-Reply-To: <166992@nixpkgs.nixlore.dev>
References: <166992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166992#issuecomment-1100508904
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, it appears this fixes building `logrotate.conf` in a  cross-compile scenario.
