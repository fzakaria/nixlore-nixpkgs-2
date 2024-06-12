From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In some cases, enabling networkd will break in-initrd network
Date: Wed, 12 Jun 2024 15:22:00 +0000
Message-ID: <157034.c2163313636@nixpkgs.nixlore.dev>
In-Reply-To: <157034@nixpkgs.nixlore.dev>
References: <157034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157034#issuecomment-2163313636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, at least it's easier with systemd initrd, since you can just do `boot.initrd.systemd.network = config.systemd.network;`

Why isn't this the default?
