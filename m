From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megacmd: 1.2.0 -> 1.4.0
Date: Mon, 10 May 2021 18:16:28 +0000
Message-ID: <122405.c837082654@nixpkgs.nixlore.dev>
In-Reply-To: <122405@nixpkgs.nixlore.dev>
References: <122405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122405#issuecomment-837082654
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have
- Added myself to maintainers
- Changed the license
- Built against the latest ffmpeg

The latter works for now, but [comments on the AUR](https://aur.archlinux.org/packages/megacmd/) indicate the build will break with ffmpeg 4.4.1.

How much of this (if any) should be a new PR?
