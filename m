From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.re:_1.10.4_=E2=86=92_1.11.0?=
Date: Mon, 25 Sep 2023 21:14:22 +0000
Message-ID: <256745.c1734472251@nixpkgs.nixlore.dev>
In-Reply-To: <256745@nixpkgs.nixlore.dev>
References: <256745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256745#issuecomment-1734472251
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ligo is using ctypes 0.1 rather than 0.3 so this is a dune issue from updating to 3.11. That can probably be fixed by a simple patch.
