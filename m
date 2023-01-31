From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Tue, 31 Jan 2023 09:02:58 +0000
Message-ID: <207552.c1409993561@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1409993561
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may also be a good idea to bump your kernel to `linuxPackages_testing`. I could not get to the desktop at all with 6.1.x, had to update to 6.2-rc5. With that and bleeding edge mesa it has finally been somewhat usable.
