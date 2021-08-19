From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: init at 4.9.0
Date: Thu, 19 Aug 2021 03:15:33 +0000
Message-ID: <134627.c901576818@nixpkgs.nixlore.dev>
In-Reply-To: <134627@nixpkgs.nixlore.dev>
References: <134627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134627#issuecomment-901576818
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot spend time patching this library to use the system libs - I feel like it is a total waste of human effort if the upstream people do not care to support that.

The arch linux changes to enable this if somebody else wants to try https://github.com/archlinux/svntogit-community/blob/packages/osquery/trunk/PKGBUILD
