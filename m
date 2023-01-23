From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n98-magerun: init at 2.3.0, n98-magerun2: init at 6.1.1
Date: Mon, 23 Jan 2023 20:24:52 +0000
Message-ID: <212296.c1400933240@nixpkgs.nixlore.dev>
In-Reply-To: <212296@nixpkgs.nixlore.dev>
References: <212296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212296#issuecomment-1400933240
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But "nix-build" shouldn't allow me to build this package when then it's not what nix uses in production.

`nix build .#n98-magerun` does not work on my machine, and I guess not on yours either.
