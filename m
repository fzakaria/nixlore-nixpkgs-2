From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Fri, 02 Jun 2023 19:33:06 +0000
Message-ID: <186810.c1574218570@nixpkgs.nixlore.dev>
In-Reply-To: <186810@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#issuecomment-1574218570
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @phaer Updated the derivation to the latest release, however it needs to be tested more. Currently the Postgres script type is not working. Any help debugging will be highly appreciated.
> 
> Was this solved?

Not really - but I think it is okay to merge it without supporting that (it is a very recent feature anyway) and hopefully the solution will become obvious once people play with it a little bit.
