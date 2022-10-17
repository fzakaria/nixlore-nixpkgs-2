From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Mon, 17 Oct 2022 11:09:34 +0000
Message-ID: <194749.c1280689570@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#issuecomment-1280689570
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, meant to post a response.

> That's less than 0.5% of nixpkgs

It's already so bloated we should just keep adding more? Keeping a generated 1MB file out of the repo seems like a very easy win with basically no downside, it's not like adding another input is a hassle.

> for more than a thousand of FOSS games and game mods

Sound like a perfect example of something that can live in it's own repo.

> That seems like a good tradeoff to me

People with bad internet would likely disagree.
