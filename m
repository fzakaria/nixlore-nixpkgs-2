From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.18.2 -> 1.18.4
Date: Wed, 30 Aug 2023 08:37:07 +0000
Message-ID: <155414.c1698736779@nixpkgs.nixlore.dev>
In-Reply-To: <155414@nixpkgs.nixlore.dev>
References: <155414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155414#issuecomment-1698736779
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/252283 now does this. I opted to listing both the PCI/USB ID and the path to the script (so returning an attribute set), due to how it's wired up in the module system.
