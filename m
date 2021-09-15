From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: remove udev-settle dependency
Date: Wed, 15 Sep 2021 06:49:13 +0000
Message-ID: <134302.c919747413@nixpkgs.nixlore.dev>
In-Reply-To: <134302@nixpkgs.nixlore.dev>
References: <134302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134302#issuecomment-919747413
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this PR cherry-picked onto nixos-unstable (364b5555ee04bf61ee0075a3adab4c9351a8d38c).

The problem I was having where my laptop took 3 minutes to boot is now fixed, and gnome3 (with GDM and xorg) works fine. Thanks!
