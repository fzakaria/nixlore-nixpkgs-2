From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Thu, 10 Nov 2022 07:00:07 +0000
Message-ID: <199709.c1309853856@nixpkgs.nixlore.dev>
In-Reply-To: <199709@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#issuecomment-1309853856
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a regression in `gnome.gnome-maps` on the `staging-next` branch, and this update didn't solve it.  Perhaps some of you can have a look?  (The failure will reach 21.11 release otherwise.)  https://hydra.nixos.org/job/nixpkgs/staging-next/gnome.gnome-maps.x86_64-linux
