From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: twemoji-color-font: Use release tarball font instead of building from source to reduce build times?
Date: Mon, 14 Sep 2020 07:13:29 +0000
Message-ID: <97871.c691866130@nixpkgs.nixlore.dev>
In-Reply-To: <97871@nixpkgs.nixlore.dev>
References: <97871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97871#issuecomment-691866130
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm conflicted: on one hand NixOS is a source based distribution and building from source makes it possible to apply patches and whatnot, but on the other it's just a font without any executable stuff and 1.5 hours is a lot.

I guess it depends on how valuable build time is?
