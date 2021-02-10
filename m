From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Wed, 10 Feb 2021 01:22:25 +0000
Message-ID: <111951.c776361582@nixpkgs.nixlore.dev>
In-Reply-To: <111951@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#issuecomment-776361582
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One additional question: Currently the option is called `services.quake3-server`, the `.nix` file is also called `quake3-server.nix`, but the created systemd service is called `q3ds.service`. Should have a single name for all of them? And is `quake3-server` better than just `quake3`?

I'm not sure what the convention is...
