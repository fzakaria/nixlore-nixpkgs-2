From: "adryd325" <adryd325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sys-kernel-debug.mount" fails when running `nixos-rebuild switch` in a Proxmox LXC
Date: Thu, 03 Feb 2022 00:14:14 +0000
Message-ID: <157918.c1028479229@nixpkgs.nixlore.dev>
In-Reply-To: <157918@nixpkgs.nixlore.dev>
References: <157918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157918#issuecomment-1028479229
X-GitHub-Login: adryd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some extra info
nesting is enabled for the lxc in proxmox settings

![image](https://user-images.githubusercontent.com/48024900/152259249-d307cb02-d68d-4b84-ae93-34ae5a087d42.png)

and I'm using pve 7.0-13 as the host
