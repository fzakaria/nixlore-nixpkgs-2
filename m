From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: using a newer mesa version for drivers crashes DEs under wayland
Date: Mon, 03 Apr 2023 08:47:32 +0000
Message-ID: <223729.c1493922667@nixpkgs.nixlore.dev>
In-Reply-To: <223729@nixpkgs.nixlore.dev>
References: <223729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223729#issuecomment-1493922667
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, just for statistics' sake, if you are affected, can you please post your specs (specifically _all_ GPUs, even if you don't use some of them), kernel version and which compositors are affected (Sway seems to be a good test to see if it's all of them or only some).

I was affected, I run an intel core i7 1260P with integrated graphics, no other GPU on the system.
Latest kernel from unstable, so 6.2.8.
Standard Gnome DE with wayland.
