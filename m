From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: standardise attrset type syntax
Date: Mon, 30 Jan 2023 22:36:07 +0000
Message-ID: <213650.c1409468358@nixpkgs.nixlore.dev>
In-Reply-To: <213650@nixpkgs.nixlore.dev>
References: <213650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213650#issuecomment-1409468358
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nameValuePair :: String -> Any -> { name :: String; value :: Any; }`

Definitely this one, the `name :: String` is consistent with `nameValuePair :: String -> ...`
