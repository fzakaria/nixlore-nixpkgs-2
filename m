From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.irmin: 2.6.0 -> 2.7.1
Date: Thu, 08 Jul 2021 14:26:13 +0000
Message-ID: <129434.c876485527@nixpkgs.nixlore.dev>
In-Reply-To: <129434@nixpkgs.nixlore.dev>
References: <129434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129434#issuecomment-876485527
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.7.0 seems to require extra changes to the expressions to compile. Try having a look at the diff of the upstream opam files for an indication of the changes necessary.
