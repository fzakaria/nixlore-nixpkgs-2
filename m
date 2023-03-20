From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sniffnet: 1.1.1 -> 1.1.2
Date: Mon, 20 Mar 2023 10:02:40 +0000
Message-ID: <221916.c1475936562@nixpkgs.nixlore.dev>
In-Reply-To: <221916@nixpkgs.nixlore.dev>
References: <221916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221916#issuecomment-1475936562
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what did I miss  :'( 
```
➜ nix-build -A sniffnet
this path will be fetched (4.78 MiB download, 15.95 MiB unpacked):
  /nix/store/4bjpb8fm9i58km3gm4zxzi13blghhbjg-sniffnet-1.1.2
copying path '/nix/store/4bjpb8fm9i58km3gm4zxzi13blghhbjg-sniffnet-1.1.2' from 'https://cache.nixos.org'...
/nix/store/4bjpb8fm9i58km3gm4zxzi13blghhbjg-sniffnet-1.1.2
nixpkgs3 on  sniffnet:refs/pull/221916/head 
➜ result/bin/sniffnet 

  /---------------------------------------------------------\
 |     _____           _    __    __                  _      |
 |    / ____|         (_)  / _|  / _|                | |     |
 |   | (___    _ __    _  | |_  | |_   _ __     ___  | |_    |
 |    \___ \  | '_ \  | | |  _| |  _| | '_ \   / _ \ | __|   |
 |    ____) | | | | | | | | |   | |   | | | | |  __/ | |_    |
 |   |_____/  |_| |_| |_| |_|   |_|   |_| |_|  \___|  \__|   |
 |                                                           |
 |                   ___________                             |
 |                  /___________\                            |
 |                 | ___________ |                           |
 |                 | |         | |                           |
 |                 | | v1.1.2  | |                           |
 |                 | |_________| |________________________   |
 |                 \_____________/   by Giuliano Bellini  )  |
 |                 / ''''''''''' \                       /   |
 |                / ::::::::::::: \                  =D-'    |
 |               (_________________)                         |
  \_________________________________________________________/
Error: GraphicsCreationFailed(GraphicsAdapterNotFound)
```
