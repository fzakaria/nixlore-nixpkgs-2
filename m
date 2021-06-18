From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.tls: 0.13.1 -> 0.13.2
Date: Fri, 18 Jun 2021 10:13:10 +0000
Message-ID: <125882.c863927253@nixpkgs.nixlore.dev>
In-Reply-To: <125882@nixpkgs.nixlore.dev>
References: <125882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125882#issuecomment-863927253
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opam additionally lists as dependencies:

* ptime
* x509
* ppx_jane (not sure if nativeBuildInputs or propagatedBuildInputs though)
