From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add phpPackage option
Date: Mon, 11 Jan 2021 16:03:57 +0000
Message-ID: <108872.c758049341@nixpkgs.nixlore.dev>
In-Reply-To: <108872@nixpkgs.nixlore.dev>
References: <108872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108872#issuecomment-758049341
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion - **I** think the best way forward is to add a `phpPackage` option but a room full of people, all smarter than myself, don't think this is the best way forward... so my opinion is wrong. I'm OK with that :smile: 

I don't use the `nextcloud` module so my participation ends here. I think it is pretty straight forward to implement any of the above suggestions. I'd just ask that when someone makes a PR they include db195155faed908103175670febe891dd0091e36 because it removed duplicate generated configuration :+1:
