From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Wed, 10 May 2023 15:11:11 +0000
Message-ID: <225877.rc1190057628@nixpkgs.nixlore.dev>
In-Reply-To: <225877.rc1183703967@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.rc1183703967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1190057628
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -34,17 +34,21 @@ Keep an old app running and swap the ports when the new one is booted.
>            host = "*4";

that's correct.
