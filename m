From: "JalilArfaoui" <JalilArfaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: VMware Player
Date: Thu, 17 Mar 2022 20:30:20 +0000
Message-ID: <142553.c1071389472@nixpkgs.nixlore.dev>
In-Reply-To: <142553@nixpkgs.nixlore.dev>
References: <142553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142553#issuecomment-1071389472
X-GitHub-Login: JalilArfaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dont use windows personally or professionnaly but I am confident qemu can do that or virtualbox if you are not required to use the vmware player. qemu supports .vmdk files too (or at least, it's possible to convert those to a qemu compatible format, aka qcow

No @teto , VirtualBox is not able to make 3D Graphics work properly under Windows 10, either lagging terribly, either crashing. I’ve tried Gnome Boxes too, but no GPU is even detected … I’ll give qemu a try !
