From: "egrieco" <egrieco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opensnitch Rules
Date: Wed, 15 Jan 2025 20:21:00 +0000
Message-ID: <223913.c2593856397@nixpkgs.nixlore.dev>
In-Reply-To: <223913@nixpkgs.nixlore.dev>
References: <223913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223913#issuecomment-2593856397
X-GitHub-Login: egrieco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't the data field a duplication of list field? It would be tedious to manage lots of rules.

I had wondered the same thing when I initially looked at Nix based configuration of OpenSnitch.

Further, if configuring via Nix, is it still possible to add and exit "runtime" rules? It seems that configuring Firefox preferences via Nix puts it into "managed" mode and disallows editing of config except through Nix.
