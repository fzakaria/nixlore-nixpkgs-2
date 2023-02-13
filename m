From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: 0.23.0 -> 0.23.2
Date: Mon, 13 Feb 2023 20:30:36 +0000
Message-ID: <216140.c1428638970@nixpkgs.nixlore.dev>
In-Reply-To: <216140@nixpkgs.nixlore.dev>
References: <216140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216140#issuecomment-1428638970
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 thanks for figuring this out! There's no way I was going to figure out those hacks you added. I was able to upgrade the installation on my machine and it seems to mostly work. I will note that I promptly ran into https://gitlab.com/signald/signald/-/issues/351, which will only affect new users. Do not logout (ever, it seems - registration as a primary device is a nightmare)!
