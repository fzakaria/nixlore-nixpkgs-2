From: "nima2007" <nima2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcrypt: patch to include stdlib.h instead of malloc.h to build on darwin
Date: Thu, 31 Dec 2020 02:44:49 +0000
Message-ID: <108009.c752823043@nixpkgs.nixlore.dev>
In-Reply-To: <108009@nixpkgs.nixlore.dev>
References: <108009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108009#issuecomment-752823043
X-GitHub-Login: nima2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Updated license to GPL version 3 based on the file "COPYING" in source code root
