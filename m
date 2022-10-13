From: "Kid0h" <Kid0h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: overwatch 2 - Nvidia X Error: Overflow with BadValue (MIT-SHM).
Date: Thu, 13 Oct 2022 19:47:29 +0000
Message-ID: <195126.c1278104970@nixpkgs.nixlore.dev>
In-Reply-To: <195126@nixpkgs.nixlore.dev>
References: <195126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195126#issuecomment-1278104970
X-GitHub-Login: Kid0h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm experiencing the same problem.
> 
> @Kid0h What is your hardware, output of `nix-shell -p nix-info --run "nix-info -m"`, and could you also post the error message that happens?

@imsofi I'm not using NixOS, but this problem also happens on Ubuntu and even arch based operating systems like Manjaro.. so I don't think it has anything to do with the distro, actually, I just installed today a FRESH copy of a the latest Ubuntu 22.04.01 and installed just lutris on it, still same issue with the explorer.exe explosion.

Anyways here's some info about my machine:
OS: Ubuntu 22.04.1 LTS x86_64
Kernel: 5.17.9-xanmod1
DE: GNOME
WM: Mutter
CPU: Intel i7-8700 (12) @ 4.600GHz
GPU: NVIDIA GeForce GTX 1070
Memory: 4109MiB / 32042MiB
