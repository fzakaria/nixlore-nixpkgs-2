From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.ocsigen=5Fserver:_fix_build;_2.15?= =?utf-8?q?.0_=E2=86=92_2.16.0?=
Date: Sat, 25 Jul 2020 18:03:07 +0000
Message-ID: <93612.c663883857@nixpkgs.nixlore.dev>
In-Reply-To: <93612@nixpkgs.nixlore.dev>
References: <93612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93612#issuecomment-663883857
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry I it's not worded clearly:

* The build fix is just the patch added in a3a85f7e8c4a3945dd0d4a300263cdb5bea9edb8 (also applies on 2.15.0)*
* 2.16.0 is supposed to increase compatibility with lwt 5 according to [ocsigen_server's change log](https://github.com/ocsigen/ocsigenserver/blob/master/CHANGES#L2)
