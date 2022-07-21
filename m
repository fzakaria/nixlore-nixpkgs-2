From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cohttp-async: Remove redundant patch that doesn't apply
Date: Thu, 21 Jul 2022 08:01:10 +0000
Message-ID: <182274.c1191170996@nixpkgs.nixlore.dev>
In-Reply-To: <182274@nixpkgs.nixlore.dev>
References: <182274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182274#issuecomment-1191170996
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. `bonsai` fails to build with OCaml ≠ 4.13:

> Error: Library "patdiff.expect_test_patdiff" not found.
