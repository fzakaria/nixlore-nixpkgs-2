From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.octavius: 0.2.0 -> 1.2.2
Date: Mon, 07 Jun 2021 20:56:18 +0000
Message-ID: <125891.c856251429@nixpkgs.nixlore.dev>
In-Reply-To: <125891@nixpkgs.nixlore.dev>
References: <125891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125891#issuecomment-856251429
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I be using `useDune2 = lib.versionAtLeast ocaml.version "4.08"` in (mostly) every package?
