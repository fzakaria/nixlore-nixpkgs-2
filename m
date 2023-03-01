From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lustre-v6: rename from ocamlPackages.lustre-v6
Date: Wed, 01 Mar 2023 23:31:34 +0000
Message-ID: <219052.c1451025915@nixpkgs.nixlore.dev>
In-Reply-To: <219052@nixpkgs.nixlore.dev>
References: <219052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219052#issuecomment-1451025915
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation is that the Lustre compiler does not behave differently in different versions of OCaml (https://github.com/NixOS/nixpkgs/pull/194417#issuecomment-1267182359), so it should be on the same level as Heptagon.
