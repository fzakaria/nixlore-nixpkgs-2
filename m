From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Wed, 23 Dec 2020 16:30:21 +0000
Message-ID: <104292.c750375173@nixpkgs.nixlore.dev>
In-Reply-To: <104292@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#issuecomment-750375173
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given it's a new feature and not a bugfix, in my opinion it's something that cannot be backported, especially seeing as it's risky given the fact it touches a quite core part of our system. Sorry! :/
