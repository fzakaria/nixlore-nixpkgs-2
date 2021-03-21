From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] epkowa: add epson perfection v600 and v37/v370
Date: Sun, 21 Mar 2021 18:10:02 +0000
Message-ID: <117124.c803634289@nixpkgs.nixlore.dev>
In-Reply-To: <117124@nixpkgs.nixlore.dev>
References: <117124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117124#issuecomment-803634289
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build failure from the bot above must be due to a temporary server issue at archive.org as I just checked now and it's working again.

last time it wasn't working at all because archive.org regenerates archives on the fly and they don't actually have the right hash. At least that was what happened last time.

Can you fix the tarball on master first, and open a backport then ?
