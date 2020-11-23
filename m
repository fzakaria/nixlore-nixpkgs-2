From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ can't boot with latest kernel 5.7.19
Date: Mon, 23 Nov 2020 08:01:05 +0000
Message-ID: <97064.c731994101@nixpkgs.nixlore.dev>
In-Reply-To: <97064@nixpkgs.nixlore.dev>
References: <97064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97064#issuecomment-731994101
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rjpcasalino `linuxPackages.kernel` is currently `5.4.78`. So it should be the same as `pkgs.linuxPackages_5_4`
