From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Tue, 12 Jul 2022 12:35:19 +0000
Message-ID: <178258.c1181706489@nixpkgs.nixlore.dev>
In-Reply-To: <178258@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#issuecomment-1181706489
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres 

Thank you!

> Even better, you can create a new package `cpm: init at ???` and then use it as an input of your expression.

Can I assume that it will be used as a cache (do the above process under the CPM's nix file), or should it just provide a `CPM.cmake` file?
