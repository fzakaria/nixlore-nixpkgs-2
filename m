From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit(2): 2.2.3 -> 2.2.4
Date: Wed, 23 Dec 2020 14:43:56 +0000
Message-ID: <107269.c750330664@nixpkgs.nixlore.dev>
In-Reply-To: <107269@nixpkgs.nixlore.dev>
References: <107269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107269#issuecomment-750330664
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `ncurses` is needed as `checkInputs` for OCaml < 4.07.
