From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vaultwarden admin panel can't read server version
Date: Sun, 11 Feb 2024 18:39:18 +0000
Message-ID: <216409.c1937833990@nixpkgs.nixlore.dev>
In-Reply-To: <216409@nixpkgs.nixlore.dev>
References: <216409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216409#issuecomment-1937833990
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Should be fixed in next vaultwarden release, but as a workaround you can use overrideAttrs to inject the variable:

I still needed the workaround in nixos 23.11 with vaultwarden 1.30.1.
