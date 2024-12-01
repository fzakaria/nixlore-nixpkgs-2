From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: check for package exclusions by name for default program modules
Date: Sun, 01 Dec 2024 14:51:27 +0000
Message-ID: <247036.c2509801977@nixpkgs.nixlore.dev>
In-Reply-To: <247036@nixpkgs.nixlore.dev>
References: <247036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247036#issuecomment-2509801977
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I lost track of this.

It definitely makes sense to have the `notExcluded` match the behaviour of `utils.removePackagesByName`.
