From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Added packages n98-magerun and n98-magerun2
Date: Mon, 23 Jan 2023 12:21:50 +0000
Message-ID: <212249.c1400255969@nixpkgs.nixlore.dev>
In-Reply-To: <212249@nixpkgs.nixlore.dev>
References: <212249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212249#issuecomment-1400255969
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make my point here.

I'm asking you to check if it would be possible to build the phar from the source because security wise, I'm a bit reluctant to use a random phar file and add it in Nix.

Of course, for someone using Magento every day, this is a nonsense because you use the tool everyday and you know that site, but for someone like me who never used anything from Magento... I'm a bit reluctant putting trust into something I never heard of yet.

This is the reason why I prefer to check if it would be possible to build it from the Github source and/or download the asset from Github directly.
