From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.ocamlbuild:_0.14.1_=E2=86=92_0.14?= =?utf-8?q?.2?=
Date: Mon, 10 Oct 2022 11:06:14 +0000
Message-ID: <194703.r1135840618@nixpkgs.nixlore.dev>
In-Reply-To: <194703@nixpkgs.nixlore.dev>
References: <194703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194703#pullrequestreview-1135840618
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

on x86_64-darwin all haxe version fail to build with segv 11 (so it doesn't seem related to ocamlbuild change), ocaml-ng.ocamlPackages_4_14.arp fail (but it is also broken on master) that cause jackline fail to build

Reviewed-by: Et7f3 <Et7f3@users.noreply.github.com>
