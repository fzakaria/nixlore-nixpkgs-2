From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: Update dependencies for Coccinelle
Date: Mon, 24 Oct 2022 11:54:59 +0000
Message-ID: <197184.c1288922746@nixpkgs.nixlore.dev>
In-Reply-To: <197184@nixpkgs.nixlore.dev>
References: <197184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197184#issuecomment-1288922746
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to fix that but got stuck. From the warning in https://github.com/thierry-martinez/pyml/pull/87, it looks like that `utop` package might need `cmx` files? I am not familiar with OCaml to know if it is expected.
