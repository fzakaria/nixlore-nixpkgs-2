From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: 2.13.3 -> 2.15.1
Date: Thu, 01 Jun 2023 21:23:24 +0000
Message-ID: <233439.c1572804619@nixpkgs.nixlore.dev>
In-Reply-To: <233439@nixpkgs.nixlore.dev>
References: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439#issuecomment-1572804619
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now also updated the `nix-fallback-paths.nix` file. That file is seemingly entirely undocumented, but because I was annoyed with having to update it manually, I created https://github.com/NixOS/nixpkgs/pull/235463 to automate this a bit better.
