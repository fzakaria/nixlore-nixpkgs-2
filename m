From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox won't let me install add-ons. Now what?
Date: Mon, 07 Dec 2020 22:58:09 +0000
Message-ID: <105987.c740231726@nixpkgs.nixlore.dev>
In-Reply-To: <105987@nixpkgs.nixlore.dev>
References: <105987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105987#issuecomment-740231726
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be possible to deal with addons in a similar way as we deal with system user accounts: with a `declarativeAddons = true;` to mean "only allow addons defined in Nix".
