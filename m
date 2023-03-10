From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml_4_00_1, ocaml_4_03: mark as insecure
Date: Fri, 10 Mar 2023 14:21:51 +0000
Message-ID: <120772.c1463873972@nixpkgs.nixlore.dev>
In-Reply-To: <120772@nixpkgs.nixlore.dev>
References: <120772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120772#issuecomment-1463873972
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OCaml <= 4.04 should be OK to be marked as insecure now.

Seems like there's very few things that needs `4.05` as well, mainly older versions of coq.
cc @vbgl
