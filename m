From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving: 4.4.1 -> 4.5
Date: Wed, 10 Jun 2020 23:46:04 +0000
Message-ID: <90073.c642323524@nixpkgs.nixlore.dev>
In-Reply-To: <90073@nixpkgs.nixlore.dev>
References: <90073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90073#issuecomment-642323524
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally tested `ocaml-ng.ocamlPackages_4_06.bap`, found it was working.

Both `ocamlPackages.irmin-http` and `ocamlPackages.irmin-unix` built on my machine with this change pulled down. I don't know why they failed on the automated build.

I would support the merge of this update.
