From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mariadb: updates (2nd try)
Date: Thu, 17 Feb 2022 13:32:18 +0000
Message-ID: <160053.c1042953116@nixpkgs.nixlore.dev>
In-Reply-To: <160053@nixpkgs.nixlore.dev>
References: <160053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160053#issuecomment-1042953116
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke darwin build.  OfBorg reported it, too.  It will be blocking the `nixpkgs-unstable` channel.
https://hydra.nixos.org/job/nixpkgs/trunk/mariadb.x86_64-darwin
