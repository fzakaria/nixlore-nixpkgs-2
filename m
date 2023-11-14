From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycyphal & python3Packages.pyuavcan: init pycyphal at 1.15.2 & deprecate pyuavcan
Date: Tue, 14 Nov 2023 11:28:36 +0000
Message-ID: <249535.c1810029968@nixpkgs.nixlore.dev>
In-Reply-To: <249535@nixpkgs.nixlore.dev>
References: <249535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249535#issuecomment-1810029968
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And if you reverted this, you'd need to also revert https://github.com/NixOS/nixpkgs/pull/249548 since it depends on this
