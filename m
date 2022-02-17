From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Thu, 17 Feb 2022 07:49:08 +0000
Message-ID: <160343.c1042662365@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1042662365
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Fedora seems to ship cinnamon with blueman instead of blueberry until the issue is resolved. This might be a solution, thought I'd be more keen on keeping the old gnome-bluetooth alive via the cinnamon scope instead, as otherwise once the situation is resolved it would make sense to switch back. So unless blueberry is going to be dropped the only reasonable solution would be keeping the old gnome-bluetooth, unless that's too much effort.
