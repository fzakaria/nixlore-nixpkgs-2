From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: remove mariadb darwin jobs
Date: Mon, 15 Nov 2021 14:48:23 +0000
Message-ID: <146139.c968983589@nixpkgs.nixlore.dev>
In-Reply-To: <146139@nixpkgs.nixlore.dev>
References: <146139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146139#issuecomment-968983589
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That violates our Tier 2 requirements, it seems mariadb was bumped and it broke darwin. Were the maintainers notified (I don't see any related issues).

cc @NixOS/darwin-maintainers
