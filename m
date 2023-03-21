From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_ocamlPackages.gen:_1.0_=E2=86=92_1.1?=
Date: Tue, 21 Mar 2023 17:01:24 +0000
Message-ID: <222345.c1478265681@nixpkgs.nixlore.dev>
In-Reply-To: <222345@nixpkgs.nixlore.dev>
References: <222345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222345#issuecomment-1478265681
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. As you can see in that log, it builds fine. Then tests fail because `ounit2` is not yet compatible with OCaml 5.
