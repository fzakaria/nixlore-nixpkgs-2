From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 3.0.11 -> 3.0.13
Date: Thu, 26 Aug 2021 08:35:06 +0000
Message-ID: <133543.c906208289@nixpkgs.nixlore.dev>
In-Reply-To: <133543@nixpkgs.nixlore.dev>
References: <133543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133543#issuecomment-906208289
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a problem building systemd with that new version of gnu-efi
https://github.com/NixOS/nixpkgs/issues/135758
If this is confirmed, that PR will have to be reverted unfortunately.
If anybody has time to test this.
