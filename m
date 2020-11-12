From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "lvm2-activation-generator: lvmconfig failed" displayed during boot etc.
Date: Thu, 12 Nov 2020 07:43:58 +0000
Message-ID: <103188.c725901252@nixpkgs.nixlore.dev>
In-Reply-To: <103188@nixpkgs.nixlore.dev>
References: <103188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103188#issuecomment-725901252
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also would just create a `lvm.conf` default configuration if it is not possible to disable lvm2-activation-generator somehow if lvm is not used.
