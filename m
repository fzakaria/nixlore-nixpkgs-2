From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.{ipaddr,macaddr}:_3.1.0_=E2=86=92?= =?utf-8?q?_5.0.0_and_update_all_affected_packages_(tuntap,_conduit,_cohtt?= =?utf-8?q?p,_=E2=80=A6)?=
Date: Wed, 24 Jun 2020 14:19:06 +0000
Message-ID: <91350.c648850083@nixpkgs.nixlore.dev>
In-Reply-To: <91350@nixpkgs.nixlore.dev>
References: <91350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91350#issuecomment-648850083
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `nixpkgs` OCaml 4.07 and 4.08 have identical versions of lwt. However, they have different versions of `ppx_sexp_conv`.
