From: "NikunjK8" <NikunjK8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Thu, 03 Jul 2025 15:19:46 +0000
Message-ID: <148197.c3032668098@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-3032668098
X-GitHub-Login: NikunjK8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think splitting package like Arch and Alpine does is still the best solution moving forward. Arch's [linux-firmware-intel](https://archlinux.org/packages/core/any/linux-firmware-intel/) is just about 100MB for example, still 5 times smaller than NixOS.
