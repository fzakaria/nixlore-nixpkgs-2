From: "diego898" <diego898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Freshly installed system takes too long to shutdown on virtualbox
Date: Fri, 15 Dec 2023 17:34:27 +0000
Message-ID: <253630.c1858240040@nixpkgs.nixlore.dev>
In-Reply-To: <253630@nixpkgs.nixlore.dev>
References: <253630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253630#issuecomment-1858240040
X-GitHub-Login: diego898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced this with just a fresh install of nixos 23.11 on vritualbox with kde plasta and systemd+efi options selected - with and without the `virtualisation.virtualbox.guest.enable=true;` line present.
