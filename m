From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.irmin: 2.6.0 -> 2.7.1
Date: Thu, 08 Jul 2021 16:07:10 +0000
Message-ID: <129434.c876563747@nixpkgs.nixlore.dev>
In-Reply-To: <129434@nixpkgs.nixlore.dev>
References: <129434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129434#issuecomment-876563747
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably, it seems to add a dependency on optint in some places, but I guess it may be propagated from somewhere as well (should still be added properly).
