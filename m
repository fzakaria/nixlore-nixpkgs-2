From: "kekrby" <kekrby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/modules/config/gtk/gtk-icon-cache:_do_not?= =?utf-8?q?_generate_icon_caches_=E2=80=A6?=
Date: Thu, 03 Nov 2022 16:04:53 +0000
Message-ID: <188467.c1302334704@nixpkgs.nixlore.dev>
In-Reply-To: <188467@nixpkgs.nixlore.dev>
References: <188467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188467#issuecomment-1302334704
X-GitHub-Login: kekrby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I missed this issue as it doesn't seem to happen with the `Adwaita` icon theme, which is the only one I have installed. Now, it should work correctly with the `oxygen` theme. Could you please test it again?
