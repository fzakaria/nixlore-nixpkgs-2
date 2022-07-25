From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Cannot_install_CouchDB_on_MacOS_because_Mozilla=E2=80=99s_S?= =?utf-8?q?piderMonkey_isn=E2=80=99t_available?=
Date: Mon, 25 Jul 2022 12:16:23 +0000
Message-ID: <91415.c1193974313@nixpkgs.nixlore.dev>
In-Reply-To: <91415@nixpkgs.nixlore.dev>
References: <91415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91415#issuecomment-1193974313
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CouchDB3 also fails for `aarch64` because of old spidermonkey version https://hydra.nixos.org/build/184321870/nixlog/1

Hopefully the update to version 102 should fix those problems 👀
