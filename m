From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does the sdImage builder compress the ext4 image regardless of `sdImage.compressImage`?
Date: Tue, 21 Dec 2021 16:55:25 +0000
Message-ID: <151359.c998940368@nixpkgs.nixlore.dev>
In-Reply-To: <151359@nixpkgs.nixlore.dev>
References: <151359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151359#issuecomment-998940368
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be nice. At least when I'm locally building I do not care so much about the derivations size but much more about completely unnecessarily compressing and decompressing using emulation.
