From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Wed, 09 Nov 2022 09:39:44 +0000
Message-ID: <197188.c1308476507@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1308476507
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still experience both issues (slow opening of folders, ignoring theming) on nixos-unstable, 667e5581d16745bcda791300ae7e2d73f49fff25, using xmonad.

The time it takes to open a folder seems to be roughly proportional to the number of files in the folder.
