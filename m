From: "nickjanus" <nickjanus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: adds support for windows games
Date: Sat, 15 Jan 2022 05:31:05 +0000
Message-ID: <154238.c1013616553@nixpkgs.nixlore.dev>
In-Reply-To: <154238@nixpkgs.nixlore.dev>
References: <154238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154238#issuecomment-1013616553
X-GitHub-Login: nickjanus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @legendofmiracles and @rapenne-s for reviewing! I should have some time this weekend to create a module and make the wine dependency optional, both of which seem like better ux. I do think it makes sense to have this enabled by default, if only to make installing the package less fiddly for those who want a "just works"(-ish) install, and because I've never associated "space-efficient" with nixos. 

I've used nixos for a bit, but I'm just switching over for gaming, so any suggestions on how to improve the wine experience here are welcome.
