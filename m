From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bdd: init at unstable-2022-07-14
Date: Tue, 18 Apr 2023 11:21:34 +0000
Message-ID: <226800.c1512904937@nixpkgs.nixlore.dev>
In-Reply-To: <226800@nixpkgs.nixlore.dev>
References: <226800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226800#issuecomment-1512904937
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fails to build with OCaml < 4.05. It would be nice to add a corresponding `minimalOCamlVersion`. Thanks.

Opened #226839 to fix build with OCaml 4.02 - 4.05.
