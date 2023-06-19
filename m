From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forge-mtg: 1.6.53 -> 1.6.56
Date: Mon, 19 Jun 2023 17:56:36 +0000
Message-ID: <229457.c1597551190@nixpkgs.nixlore.dev>
In-Reply-To: <229457@nixpkgs.nixlore.dev>
References: <229457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229457#issuecomment-1597551190
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, there was an incompatibility with Maven 3.9.0 that was fixed here: https://github.com/Card-Forge/forge/pull/2603

So a bump of forge-mtg will unblock us w.r.t. the Maven upgrade.
