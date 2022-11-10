From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radare2: 5.7.2 -> 5.7.8
Date: Thu, 10 Nov 2022 23:04:24 +0000
Message-ID: <200595.c1311017466@nixpkgs.nixlore.dev>
In-Reply-To: <200595@nixpkgs.nixlore.dev>
References: <200595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200595#issuecomment-1311017466
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like linking is [failing](https://logs.nix.ci/?key=nixos/nixpkgs.200595&attempt_id=ed931d37-b3c7-4b66-8a93-eeefa53685aa) on Darwin and it seems like it was failing already. I can mark it as broken or maybe someone with an access to MacOS could find a fix to that.
