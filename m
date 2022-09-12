From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation Fault in webkitgtk-2.36.5 build for 22.05
Date: Mon, 12 Sep 2022 09:09:56 +0000
Message-ID: <185695.c1243439770@nixpkgs.nixlore.dev>
In-Reply-To: <185695@nixpkgs.nixlore.dev>
References: <185695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185695#issuecomment-1243439770
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The terminal is generally built on Hydra, too: https://hydra.nixos.org/job/nixos/release-22.05/nixpkgs.gnome.gnome-terminal.x86_64-linux

I recommend that you check your channel/nixpkgs version.  You posted 5fb3a179605 above but that's a commit from April.
