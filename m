From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/tracker:_Define_env_var_so_it_can_find_mi?= =?utf-8?q?ners=E2=80=99_subcommands?=
Date: Mon, 03 Jan 2022 23:19:41 +0000
Message-ID: <153398.c1004421858@nixpkgs.nixlore.dev>
In-Reply-To: <153398@nixpkgs.nixlore.dev>
References: <153398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153398#issuecomment-1004421858
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in VM, works great. Will need https://gitlab.gnome.org/GNOME/tracker/-/merge_requests/481 to avoid showing the wrapped programs in help page but it is still an improvement (and the patch would have to go through staging so no sense waiting for it).
