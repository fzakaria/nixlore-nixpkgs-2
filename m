From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_3: use sha256 instead of hash
Date: Mon, 15 Aug 2022 19:14:17 +0000
Message-ID: <186814.c1215629151@nixpkgs.nixlore.dev>
In-Reply-To: <186814@nixpkgs.nixlore.dev>
References: <186814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186814#issuecomment-1215629151
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we instead migrate `sha256` to `hash` in the archivebox override?
