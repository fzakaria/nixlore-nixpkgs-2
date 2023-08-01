From: "dmoonfire" <dmoonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Tue, 01 Aug 2023 12:27:56 +0000
Message-ID: <246461.c1660213386@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1660213386
X-GitHub-Login: dmoonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming this could happen periodically, is there a mechanism we can use to warn others about it on build?

I would have never guessed it was a schema change plus now I need to manually edit a file that I've only created/maintained with a nix declaration.
