From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome ISO: limit exceeded
Date: Thu, 14 Oct 2021 20:35:23 +0000
Message-ID: <141521.c943710499@nixpkgs.nixlore.dev>
In-Reply-To: <141521@nixpkgs.nixlore.dev>
References: <141521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141521#issuecomment-943710499
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see around 10 MB reserve now: https://hydra.nixos.org/build/155928824
... but that pronounced jump was by around half a gigabyte (in ISO size); that still sounds worth looking into.
