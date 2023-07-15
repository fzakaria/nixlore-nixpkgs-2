From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto: 0.11.0 -> 0.11.1
Date: Sat, 15 Jul 2023 14:31:20 +0000
Message-ID: <243454.c1636785199@nixpkgs.nixlore.dev>
In-Reply-To: <243454@nixpkgs.nixlore.dev>
References: <243454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243454#issuecomment-1636785199
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the purposes of e.g. determining the rebuild count, they *are* (which is also why ofborg did not automatically build those attributes). You can build certain attributes explicitly, but that's about it.
