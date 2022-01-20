From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lablgtk3: fix version reporting
Date: Thu, 20 Jan 2022 14:52:41 +0000
Message-ID: <155871.c1017589021@nixpkgs.nixlore.dev>
In-Reply-To: <155871@nixpkgs.nixlore.dev>
References: <155871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155871#issuecomment-1017589021
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about fetching the patch (with `fetchpatch`) from <https://raw.githubusercontent.com/ocaml/opam-repository/10a48cb9fab88f67f6cb70280e0fec035c32d41c/packages/lablgtk3/lablgtk3.3.1.2/files/dune-project.patch>?
