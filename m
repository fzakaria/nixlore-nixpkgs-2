From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris2: Use derivation provided by idris2 project
Date: Fri, 07 Jan 2022 23:13:20 +0000
Message-ID: <153910.c1007811215@nixpkgs.nixlore.dev>
In-Reply-To: <153910@nixpkgs.nixlore.dev>
References: <153910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153910#issuecomment-1007811215
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably blocked by NixOS/nix#5495 

It's also not clear if importing a nix file which was copied into the store is a good idea, as mentioned in https://github.com/NixOS/nix/issues/5495#issuecomment-961218599
