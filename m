From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_production: 525.116.04 -> 535.54.03
Date: Thu, 15 Jun 2023 16:30:11 +0000
Message-ID: <237818.c1593382001@nixpkgs.nixlore.dev>
In-Reply-To: <237818@nixpkgs.nixlore.dev>
References: <237818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237818#issuecomment-1593382001
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it turns out there is an orphan file in the installer and I'm not sure what it is used for.

With the default installer it ends up in `/usr/share/nvidia/rim/RIM_GH100PROD.swidtag`
