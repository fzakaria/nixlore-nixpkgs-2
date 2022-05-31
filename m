From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.json-data-encoding: 0.10 -> 0.11
Date: Tue, 31 May 2022 08:23:53 +0000
Message-ID: <165628.c1141819346@nixpkgs.nixlore.dev>
In-Reply-To: <165628@nixpkgs.nixlore.dev>
References: <165628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165628#issuecomment-1141819346
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `resto-acl` for OCaml < 4.07.

Moreover, it seems that the two commits are in the wrong order.
