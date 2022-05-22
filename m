From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Session crashes at launch
Date: Sun, 22 May 2022 15:03:03 +0000
Message-ID: <174002.c1133914980@nixpkgs.nixlore.dev>
In-Reply-To: <174002@nixpkgs.nixlore.dev>
References: <174002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174002#issuecomment-1133914980
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it works. Thanks ! I didn't use Session for quite a time.

Not related but, I have a black screen upon launching on Wayland. Could you add support for adding wayland flags when `NIXOS_OZONE_WL` is set ? Something like here : https://github.com/NixOS/nixpkgs/blob/3d4e586313d292c9e764a8e88a1fdccb16ffb2d3/pkgs/applications/networking/instant-messengers/element/element-desktop.nix#L89
