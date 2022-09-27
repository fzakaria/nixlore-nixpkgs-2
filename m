From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Tue, 27 Sep 2022 18:36:24 +0000
Message-ID: <188389.c1259902670@nixpkgs.nixlore.dev>
In-Reply-To: <188389@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#issuecomment-1259902670
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At `carton`:
* Remove: `useDune2 = true;`
* `stdlib-shims` is still at line 2 despite not being used anymore.
